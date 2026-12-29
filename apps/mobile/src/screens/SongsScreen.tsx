import React, { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import {
  View, Text, ScrollView, StyleSheet, TouchableOpacity, TextInput,
  Keyboard, ActivityIndicator, Alert, Modal, Animated, AccessibilityInfo,
  useColorScheme,
  type ScrollViewInstance,
} from 'react-native';
import * as SecureStore from 'expo-secure-store';
import {
  ExpoSpeechRecognitionModule, useSpeechRecognitionEvent,
} from 'expo-speech-recognition';
import Sanscript from '@indic-transliteration/sanscript';
import { getOfflineSongs, syncOfflineSongs } from '../lib/offlineSongs';
import { theme, darkTheme, type Palette } from '../lib/theme';
import { verseOfTheDay } from '../lib/verses';
import SongDetailsScreen from './SongDetailsScreen';

export type Language = 'en' | 'te';

export type Song = {
  id: string;
  title: string;
  artist: string | null;
  language: string;
  lyrics: string;
  lyrics_transliteration?: string | null;
  youtube_url: string | null;
  category?: string | null;
  chords?: string | null;
  musical_key?: string | null;
  status?: string | null;
  created_at?: string | null;
};

type Props = {
  language?: Language;
  initialSearch?: string;
  onBack?: () => void;
  menuItems?: { label: string; onPress: () => void }[];
  // Increment to focus the search box (bottom-nav Search).
  focusSearchSignal?: number;
};

function normalize(value: string): string {
  return value.normalize('NFC').toLowerCase()
    .replace(/[^\w\u0C00-\u0C7F\s]/g, ' ').replace(/\s+/g, ' ').trim();
}

function romanTitle(song: Song): string {
  const first = song.lyrics_transliteration?.split('\n')[0]?.trim();
  if (first) return first;
  if (song.artist && song.artist.toLowerCase() !== 'worshipverse') return song.artist;
  try {
    return Sanscript.t(song.title, 'telugu', 'itrans_dravidian');
  } catch {
    return '';
  }
}

function searchTerms(query: string, language: Language): string[] {
  const terms = [normalize(query)];
  if (language === 'te' && /^[a-z\s]+$/i.test(query.trim())) {
    try {
      terms.push(normalize(Sanscript.t(query.trim().toLowerCase(), 'itrans_dravidian', 'telugu')));
    } catch { /* keep raw term */ }
  }
  return [...new Set(terms.filter(Boolean))];
}

function matches(song: Song, terms: string[]): boolean {
  const hay = [song.title, romanTitle(song), song.artist ?? '']
    .map(normalize).join(' ');
  return terms.some((t) => hay.includes(t));
}

// Monogram for song-card icon blocks: first letter (or digit) of the
// title, skipping leading spaces, quotes and brackets.
function monogramLetter(title: string): string {
  const cleaned = title
    .normalize('NFC')
    .replace(/^[\s"'“”‘’«»()[\]{}<>|/\\\-–—:;,.!?]+/u, '');
  const match = cleaned.match(/[\p{L}\p{N}]/u);
  return match ? match[0].toUpperCase() : '♪';
}

const CATEGORIES = ['All', 'Christmas', 'Praise', 'Worship'];

// Songs shown at first, and added each time the reader scrolls
// near the end of the list.
const PAGE_SIZE = 10;

export default function SongsScreen({ language = 'te', initialSearch = '', onBack, menuItems, focusSearchSignal = 0 }: Props) {
  const [activeLanguage, setActiveLanguage] = useState<Language>(language);
  const [songs, setSongs] = useState<Song[]>([]);
  const [search, setSearch] = useState(initialSearch);
  const [suggestOpen, setSuggestOpen] = useState(false);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [downloadProgress, setDownloadProgress] = useState<{downloaded:number;total:number;done:boolean}|null>(null);
  const [selectedSong, setSelectedSong] = useState<Song | null>(null);
  const [isListening, setIsListening] = useState(false);
  const [sort, setSort] = useState<'latest' | 'az'>('latest');
  const [category, setCategory] = useState('All');
  const [artist, setArtist] = useState<string | null>(null);
  const [chordsOnly, setChordsOnly] = useState(false);
  const [letter, setLetter] = useState<string | null>(null);
  const [menuOpen, setMenuOpen] = useState(false);
  const [requestVersion, setRequestVersion] = useState(0);
  const [visibleCount, setVisibleCount] = useState(PAGE_SIZE);
  // Default view stops at the first 10 newest until "View all songs".
  const [showAllSongs, setShowAllSongs] = useState(false);
  const scrollRef = useRef<ScrollViewInstance | null>(null);
  const songListY = useRef(0);
  const verse = useMemo(() => verseOfTheDay(), []);
  const systemScheme = useColorScheme();
  const [dark, setDark] = useState(systemScheme === 'dark');
  useEffect(() => {
    SecureStore.getItemAsync('wv-theme')
      .then((saved) => {
        if (saved === 'dark' || saved === 'light') setDark(saved === 'dark');
      })
      .catch(() => {});
  }, []);
  const palette: Palette = dark ? darkTheme : theme;
  const styles = useMemo(() => makeStyles(palette), [palette]);
  const searchInputRef = useRef<{ focus: () => void } | null>(null);
  useEffect(() => {
    if (focusSearchSignal > 0) {
      scrollRef.current?.scrollTo({ y: 0, animated: true });
      const t = setTimeout(() => searchInputRef.current?.focus(), 350);
      return () => clearTimeout(t);
    }
  }, [focusSearchSignal]);
  // Subtle section fade-in, skipped with reduced motion.
  const fade = useRef(new Animated.Value(0)).current;
  useEffect(() => {
    let cancelled = false;
    AccessibilityInfo.isReduceMotionEnabled()
      .then((reduced) => {
        if (cancelled) return;
        if (reduced) { fade.setValue(1); return; }
        Animated.timing(fade, {
          toValue: 1, duration: 450, useNativeDriver: true,
        }).start();
      })
      .catch(() => fade.setValue(1));
    return () => { cancelled = true; };
  }, [fade]);
  const isTe = activeLanguage === 'te';

  useSpeechRecognitionEvent('result', (event) => {
    const transcript = event.results?.[0]?.transcript;
    if (transcript) { setSearch(transcript); setSuggestOpen(true); }
  });
  useSpeechRecognitionEvent('end', () => setIsListening(false));
  useSpeechRecognitionEvent('error', () => setIsListening(false));

  const loadSongs = useCallback(async () => {
    setError('');
    let cached: Song[] = [];
    try {
      cached = await getOfflineSongs(activeLanguage);
      if (cached.length > 0) { setSongs(cached); setLoading(false); }
      else { setSongs([]); setLoading(true); }
    } catch {
      setError('Unable to access offline song storage.');
      setLoading(false);
      return;
    }
    try {
      const updated = await syncOfflineSongs((progress) => {
        if (progress.downloaded < progress.total || progress.done) {
          setDownloadProgress(progress);
        }
      });
      setSongs(updated.filter((s) => s.language === activeLanguage));
      setError('');
    } catch {
      if (cached.length === 0) {
        setSongs([]);
        setError('Internet tho okasari open cheyyandi, anni songs automatic ga download avutayi. (Open once with internet — all songs download automatically.)');
      }
    } finally {
      setLoading(false);
    }
  }, [activeLanguage]);

  useEffect(() => { loadSongs(); }, [loadSongs, requestVersion]);

  async function toggleVoiceSearch() {
    try {
      if (isListening) { await ExpoSpeechRecognitionModule.stop(); return; }
      Keyboard.dismiss();
      await ExpoSpeechRecognitionModule.requestPermissionsAsync();
      setIsListening(true);
      await ExpoSpeechRecognitionModule.start({
        lang: isTe ? 'te-IN' : 'en-IN', interimResults: false, continuous: false,
      });
    } catch {
      setIsListening(false);
      Alert.alert('Voice Search', 'Unable to start voice search. Please check microphone permissions.');
    }
  }

  const terms = useMemo(() => searchTerms(search, activeLanguage), [search, activeLanguage]);

  const suggestions = useMemo(() => {
    if (!search.trim()) return [];
    return songs.filter((s) => matches(s, terms)).slice(0, 8);
  }, [songs, search, terms]);

  const letters = useMemo(() => {
    const set = new Set<string>();
    songs.forEach((s) => { const c = s.title.trim()[0]; if (c) set.add(c.toUpperCase()); });
    return [...set].sort();
  }, [songs]);

  const hasChords = useMemo(() => songs.some((s) => !!s.chords), [songs]);

  // Trending: no view counts exist, so newest additions (30 days).
  const trending = useMemo(() => {
    const byNewest = [...songs].sort(
      (a, b) => (b.created_at ?? '').localeCompare(a.created_at ?? ''));
    const recent = byNewest.filter(
      (s) => !!s.created_at &&
        Date.now() - new Date(s.created_at).getTime() < 30 * 86400000);
    return (recent.length >= 6 ? recent : byNewest).slice(0, 12);
  }, [songs]);

  const artists = useMemo(() => {
    const counts = new Map<string, number>();
    songs.forEach((s) => {
      const name = s.artist?.trim();
      if (!name || /^(worship\s?verse|sharon a\.?g\.? church)$/i.test(name)) return;
      counts.set(name, (counts.get(name) ?? 0) + 1);
    });
    return [...counts.entries()]
      .map(([name, count]) => ({ name, count }))
      .sort((a, b) => b.count - a.count || a.name.localeCompare(b.name))
      .slice(0, 12);
  }, [songs]);

  const filtered = useMemo(() => {
    let list = songs;
    if (search.trim()) list = list.filter((s) => matches(s, terms));
    if (category !== 'All') list = list.filter((s) => s.category === category);
    if (artist) list = list.filter((s) => s.artist?.trim() === artist);
    if (chordsOnly) list = list.filter((s) => !!s.chords);
    if (letter) list = list.filter((s) => s.title.trim()[0]?.toUpperCase() === letter);
    return [...list].sort((a, b) => sort === 'az'
      ? a.title.localeCompare(b.title)
      : (b.created_at ?? '').localeCompare(a.created_at ?? ''));
  }, [songs, search, terms, category, artist, chordsOnly, letter, sort]);

  // Any search/filter/sort change starts again from the first page.
  useEffect(() => {
    setVisibleCount(PAGE_SIZE);
    setShowAllSongs(false);
  }, [search, category, artist, chordsOnly, letter, sort, activeLanguage]);

  const isDefaultView =
    !search.trim() && category === 'All' && !artist && !chordsOnly && !letter && sort === 'latest';
  const viewAllGateActive = isDefaultView && !showAllSongs;

  const visibleSongs = filtered.slice(0, visibleCount);
  const hasMoreSongs = visibleCount < filtered.length;

  if (selectedSong) {
    return <SongDetailsScreen song={selectedSong} onBack={() => setSelectedSong(null)} />;
  }

  const isNew = (s: Song) =>
    !!s.created_at && Date.now() - new Date(s.created_at).getTime() < 30 * 86400000;

  return (
    <View style={styles.screen}>
      <View style={styles.header}>
        {onBack ? (
          <TouchableOpacity onPress={onBack}><Text style={styles.headerAction}>←</Text></TouchableOpacity>
        ) : <View style={styles.headerSpacer} />}
        <View style={styles.brand}>
          <Text style={styles.brandName}>WorshipVerse</Text>
          <Text style={styles.brandSub}>SHARON A.G. CHURCH</Text>
        </View>
        {menuItems ? (
          <TouchableOpacity onPress={() => setMenuOpen(true)}>
            <Text style={styles.headerAction}>☰</Text>
          </TouchableOpacity>
        ) : <View style={styles.headerSpacer} />}
      </View>
      <View style={styles.goldRule} />
      {downloadProgress && downloadProgress.total > 0 && (
        <View style={styles.downloadBanner}>
          <Text style={styles.downloadText}>
            {downloadProgress.done
              ? `✓ ${downloadProgress.total} songs downloaded — offline ready`
              : `Downloading songs… ${downloadProgress.downloaded}/${downloadProgress.total}`}
          </Text>
        </View>
      )}

      <ScrollView ref={scrollRef} keyboardShouldPersistTaps="handled" showsVerticalScrollIndicator={false}
        contentContainerStyle={styles.content}
        scrollEventThrottle={200}
        onScroll={(event) => {
          const { contentOffset, contentSize, layoutMeasurement } = event.nativeEvent;
          if (hasMoreSongs && !viewAllGateActive &&
              contentOffset.y + layoutMeasurement.height >= contentSize.height - 600) {
            setVisibleCount((count) => count + PAGE_SIZE);
          }
        }}>
        <View style={styles.searchRow}>
          <TextInput
            ref={(instance) => { searchInputRef.current = instance; }}
            style={styles.searchInput}
            placeholder={isTe ? 'పాట పేరు వెతకండి...' : 'Search songs by title...'}
            placeholderTextColor={palette.muted}
            value={search}
            onChangeText={(v) => { setSearch(v); setSuggestOpen(true); }}
            onFocus={() => setSuggestOpen(true)}
            returnKeyType="search"
          />
          {!!search && (
            <TouchableOpacity style={styles.clearBtn} onPress={() => setSearch('')}>
              <Text style={styles.clearText}>✕</Text>
            </TouchableOpacity>
          )}
          <TouchableOpacity style={styles.voiceBtn} onPress={toggleVoiceSearch}>
            <Text style={styles.voiceText}>{isListening ? '■' : '🎙'}</Text>
          </TouchableOpacity>
        </View>
        {isListening && <Text style={styles.listening}>{isTe ? 'వింటున్నాను... మాట్లాడండి' : 'Listening... Speak now'}</Text>}

        {suggestOpen && search.trim() !== '' && (
          <View style={styles.suggestBox}>
            {suggestions.length === 0 ? (
              <Text style={styles.suggestEmpty}>{isTe ? 'పాటలు కనుగొనబడలేదు' : 'No songs found'}</Text>
            ) : suggestions.map((s) => (
              <TouchableOpacity key={s.id} style={styles.suggestRow}
                onPress={() => { Keyboard.dismiss(); setSuggestOpen(false); setSelectedSong(s); }}>
                <Text style={styles.suggestTitle} numberOfLines={1}>{s.title}</Text>
                {!!romanTitle(s) && <Text style={styles.suggestSub} numberOfLines={1}>{romanTitle(s)}</Text>}
              </TouchableOpacity>
            ))}
          </View>
        )}

        <View style={styles.tabs}>
          {(['te', 'en'] as Language[]).map((l) => (
            <TouchableOpacity key={l}
              style={[styles.tab, activeLanguage === l && styles.tabActive]}
              onPress={() => { setActiveLanguage(l); setSearch(''); setLetter(null); setCategory('All'); }}>
              <Text style={[styles.tabText, activeLanguage === l && styles.tabTextActive]}>
                {l === 'te' ? 'తెలుగు' : 'English'}
              </Text>
            </TouchableOpacity>
          ))}
        </View>

        <View style={styles.verseBox}>
          <Text style={styles.smallCaps}>VERSE OF THE DAY</Text>
          <Text style={styles.verseTe}>{verse.telugu}</Text>
          <Text style={styles.verseEn}>{verse.text}</Text>
          <Text style={styles.verseRef}>{verse.reference}</Text>
        </View>

        {!loading && isDefaultView && trending.length > 0 && (
          <Animated.View style={{ opacity: fade }}>
            <View style={styles.sectionHead}>
              <Text style={styles.smallCaps}>{isTe ? 'ట్రెండింగ్ పాటలు' : 'TRENDING SONGS'}</Text>
              <Text style={styles.sectionSub}>{isTe ? 'కొత్తగా చేరినవి' : 'Newest additions'}</Text>
            </View>
            <ScrollView horizontal showsHorizontalScrollIndicator={false} style={styles.chipScroll}>
              {trending.map((song) => (
                <TouchableOpacity key={song.id} style={styles.trendCard} activeOpacity={0.8}
                  accessibilityRole="button" accessibilityLabel={song.title}
                  onPress={() => { Keyboard.dismiss(); setSelectedSong(song); }}>
                  <View style={styles.songIcon}><Text style={styles.songIconText}>{monogramLetter(song.title)}</Text></View>
                  <Text style={styles.songTitle} numberOfLines={2}>{song.title}</Text>
                  <Text style={styles.newPill}>NEW</Text>
                </TouchableOpacity>
              ))}
            </ScrollView>
          </Animated.View>
        )}

        {!loading && isDefaultView && artists.length > 0 && (
          <Animated.View style={{ opacity: fade }}>
            <View style={styles.sectionHead}>
              <Text style={styles.smallCaps}>{isTe ? 'గాయకులు' : 'ARTISTS'}</Text>
            </View>
            <ScrollView horizontal showsHorizontalScrollIndicator={false} style={styles.chipScroll}>
              {artists.map((a) => (
                <TouchableOpacity key={a.name} style={styles.artistCard} activeOpacity={0.8}
                  accessibilityRole="button" accessibilityLabel={a.name}
                  onPress={() => {
                    setArtist(a.name);
                    scrollRef.current?.scrollTo({ y: songListY.current, animated: true });
                  }}>
                  <View style={styles.artistAvatar}>
                    <Text style={styles.artistInitial}>{a.name.trim().charAt(0).toUpperCase()}</Text>
                  </View>
                  <Text style={styles.artistName} numberOfLines={1}>{a.name}</Text>
                  <Text style={styles.artistCount}>
                    {a.count} {isTe ? 'పాటలు' : a.count === 1 ? 'SONG' : 'SONGS'}
                  </Text>
                </TouchableOpacity>
              ))}
            </ScrollView>
          </Animated.View>
        )}

        {!!artist && (
          <View style={styles.artistFilterRow}>
            <Text style={styles.artistFilterText}>
              {isTe ? 'గాయకుడు: ' : 'Artist: '}{artist} · {filtered.length}
            </Text>
            <TouchableOpacity style={styles.chip} onPress={() => setArtist(null)}>
              <Text style={styles.chipText}>{isTe ? 'తొలగించండి' : 'Clear'} ×</Text>
            </TouchableOpacity>
          </View>
        )}

        <ScrollView horizontal showsHorizontalScrollIndicator={false} style={styles.chipScroll}>
          {CATEGORIES.map((c) => (
            <TouchableOpacity key={c}
              style={[styles.chip, category === c && styles.chipActive]}
              onPress={() => {
                setCategory(c);
                // Bring the song list into view so the
                // category's songs are seen right away.
                scrollRef.current?.scrollTo({ y: songListY.current, animated: true });
              }}>
              <Text style={[styles.chipText, category === c && styles.chipTextActive]}>{c}</Text>
            </TouchableOpacity>
          ))}
          {hasChords && (
            <TouchableOpacity style={[styles.chip, chordsOnly && styles.chipActive]}
              onPress={() => setChordsOnly(!chordsOnly)}>
              <Text style={[styles.chipText, chordsOnly && styles.chipTextActive]}>Chords</Text>
            </TouchableOpacity>
          )}
          <TouchableOpacity style={styles.chip}
            onPress={() => setSort(sort === 'latest' ? 'az' : 'latest')}>
            <Text style={styles.chipText}>{sort === 'latest' ? 'Latest' : 'A–Z'} ⇅</Text>
          </TouchableOpacity>
        </ScrollView>

        {letters.length > 1 && (
          <ScrollView horizontal showsHorizontalScrollIndicator={false} style={styles.chipScroll}>
            <TouchableOpacity style={[styles.letter, !letter && styles.chipActive]}
              onPress={() => setLetter(null)}>
              <Text style={[styles.chipText, !letter && styles.chipTextActive]}>All</Text>
            </TouchableOpacity>
            {letters.map((l) => (
              <TouchableOpacity key={l}
                style={[styles.letter, letter === l && styles.chipActive]}
                onPress={() => setLetter(letter === l ? null : l)}>
                <Text style={[styles.chipText, letter === l && styles.chipTextActive]}>{l}</Text>
              </TouchableOpacity>
            ))}
          </ScrollView>
        )}

        {loading && (
          <View>
            <View style={styles.songGrid} accessibilityLabel="Loading songs">
              {Array.from({ length: 6 }).map((_, i) => (
                <View key={i} style={[styles.songCard, styles.skeletonCard]}>
                  <View style={styles.skeletonIcon} />
                  <View style={[styles.skeletonLine, { width: '92%' }]} />
                  <View style={[styles.skeletonLine, { width: '64%' }]} />
                  <View style={[styles.skeletonLine, { width: '48%', height: 10 }]} />
                </View>
              ))}
            </View>
            <View style={styles.status}>
              <ActivityIndicator size="large" color={palette.gold} />
              <Text style={styles.statusText}>{isTe ? 'పాటలు లోడ్ అవుతున్నాయి...' : 'Loading songs...'}</Text>
            </View>
          </View>
        )}
        {!loading && error !== '' && (
          <View style={styles.status}>
            <Text style={styles.errorText}>{error}</Text>
            <TouchableOpacity style={styles.retry} onPress={() => setRequestVersion((v) => v + 1)}>
              <Text style={styles.retryText}>Try Again</Text>
            </TouchableOpacity>
          </View>
        )}
        {!loading && !error && filtered.length === 0 && (
          <View style={styles.status}>
            <Text style={styles.emptyTitle}>{isTe ? 'పాటలు కనుగొనబడలేదు' : 'No songs found'}</Text>
          </View>
        )}

        {!loading && !error && (
          <View style={styles.songGrid}
            onLayout={(e) => { songListY.current = e.nativeEvent.layout.y; }}>
            {visibleSongs.map((song) => {
              const artistLine = song.artist && !/^(worship\s?verse|sharon a\.?g\.? church)$/i.test(song.artist.trim())
                ? song.artist
                : romanTitle(song);
              return (
                <TouchableOpacity key={song.id} style={styles.songCard} activeOpacity={0.8}
                  accessibilityRole="button" accessibilityLabel={song.title}
                  onPress={() => { Keyboard.dismiss(); setSelectedSong(song); }}>
                  <View style={styles.songIcon}><Text style={styles.songIconText}>{monogramLetter(song.title)}</Text></View>
                  <View style={styles.songCardBody}>
                  <Text style={styles.songTitle} numberOfLines={2}>{song.title}</Text>
                  {!!artistLine && (
                    <Text style={styles.songSub} numberOfLines={1}>{artistLine}</Text>
                  )}
                  <View style={styles.cardFooter}>
                    <Text style={styles.langPill}>{song.language === 'te' ? 'TELUGU' : 'ENGLISH'}</Text>
                    {isNew(song) && <Text style={styles.newPill}>NEW</Text>}
                    {!!song.category && (
                      <Text style={styles.songMeta} numberOfLines={1}>{song.category.toUpperCase()}</Text>
                    )}
                  </View>
                  </View>
                </TouchableOpacity>
              );
            })}
          </View>
        )}

        {!loading && !error && viewAllGateActive && hasMoreSongs ? (
          <TouchableOpacity style={styles.viewAllBtn} activeOpacity={0.85}
            accessibilityRole="button"
            accessibilityLabel={isTe ? 'అన్ని పాటలు చూడండి' : 'View all songs'}
            onPress={() => setShowAllSongs(true)}>
            <Text style={styles.viewAllText}>
              {isTe ? 'అన్ని పాటలు చూడండి' : 'View all songs'}
            </Text>
            <Text style={styles.viewAllSub}>
              {isTe ? `VIEW ALL SONGS · ${filtered.length} పాటలు` : `${filtered.length} SONGS`}
            </Text>
          </TouchableOpacity>
        ) : !loading && !error && hasMoreSongs ? (
          <Text style={styles.loadingMore}>
            {isTe ? 'మరిన్ని పాటలు లోడ్ అవుతున్నాయి...' : 'Loading more songs...'}
          </Text>
        ) : null}

        <View style={styles.footer}>
          <Text style={styles.footerBrand}>WorshipVerse</Text>
          <Text style={styles.footerSub}>SHARON A.G. CHURCH</Text>
        </View>
      </ScrollView>

      <Modal visible={menuOpen} transparent animationType="fade"
        onRequestClose={() => setMenuOpen(false)}>
        <TouchableOpacity style={styles.menuBackdrop} activeOpacity={1}
          onPress={() => setMenuOpen(false)}>
          <View style={styles.menuSheet}>
            <Text style={styles.smallCaps}>MENU</Text>
            <TouchableOpacity style={styles.menuRow}
              accessibilityRole="button"
              accessibilityLabel={dark ? 'Switch to light mode' : 'Switch to dark mode'}
              onPress={() => {
                const next = !dark;
                setDark(next);
                SecureStore.setItemAsync('wv-theme', next ? 'dark' : 'light').catch(() => {});
              }}>
              <Text style={styles.menuLabel}>{dark ? '☀  Light mode' : '☾  Dark mode'}</Text>
            </TouchableOpacity>
            {(menuItems ?? []).map((item) => (
              <TouchableOpacity key={item.label} style={styles.menuRow}
                onPress={() => { setMenuOpen(false); item.onPress(); }}>
                <Text style={styles.menuLabel}>{item.label}</Text>
              </TouchableOpacity>
            ))}
          </View>
        </TouchableOpacity>
      </Modal>
    </View>
  );
}

function makeStyles(t: Palette) {
  return StyleSheet.create({
  screen: { flex: 1, backgroundColor: t.ivory },
  header: {
    paddingTop: 48, paddingBottom: 14, paddingHorizontal: 20,
    flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between',
  },
  headerSpacer: { width: 28 },
  headerAction: { color: t.plum, fontSize: 22, width: 28, textAlign: 'center' },
  brand: { alignItems: 'center' },
  brandName: { fontFamily: t.serif, fontSize: 24, fontWeight: '700', color: t.plum },
  brandSub: {
    fontFamily: 'serif', fontSize: 9, letterSpacing: 2, color: t.gold, marginTop: 2 },
  goldRule: { height: 2, backgroundColor: t.gold, marginHorizontal: 20 },
  content: { paddingHorizontal: 20, paddingTop: 16, paddingBottom: 110 },
  searchRow: {
    flexDirection: 'row', alignItems: 'center',
    borderWidth: 1, borderColor: t.border, backgroundColor: t.white,
  },
  searchInput: { flex: 1, paddingHorizontal: 14, paddingVertical: 12, fontSize: 16, color: t.ink },
  clearBtn: { paddingHorizontal: 10 },
  clearText: { color: t.muted, fontSize: 15 },
  voiceBtn: { paddingHorizontal: 12, paddingVertical: 10 },
  voiceText: { fontSize: 17 },
  listening: { color: t.plum, fontSize: 13, marginTop: 8 },
  downloadBanner: { paddingHorizontal: 16, paddingVertical: 8, backgroundColor: t.white, borderBottomWidth: 1, borderBottomColor: t.border },
  downloadText: { color: t.plum, fontSize: 13, fontWeight: '600', textAlign: 'center' },
  suggestBox: { borderWidth: 1, borderTopWidth: 0, borderColor: t.border, backgroundColor: t.white },
  suggestRow: { paddingHorizontal: 14, paddingVertical: 10, borderBottomWidth: 1, borderBottomColor: t.border },
  suggestTitle: {
    fontFamily: 'serif', fontSize: 16, color: t.ink },
  suggestSub: { fontSize: 12, color: t.muted, marginTop: 2 },
  suggestEmpty: { padding: 14, color: t.muted, fontSize: 14 },
  tabs: { flexDirection: 'row', marginTop: 16, borderWidth: 1, borderColor: t.plum },
  tab: { flex: 1, paddingVertical: 10, alignItems: 'center' },
  tabActive: { backgroundColor: t.plum },
  tabText: { fontSize: 15, color: t.plum, fontWeight: '600' },
  tabTextActive: { color: t.ivory },
  verseBox: {
    marginTop: 18, borderWidth: 1, borderColor: t.border,
    borderTopWidth: 2, borderTopColor: t.gold,
    backgroundColor: t.white, padding: 16,
  },
  smallCaps: { fontSize: 10, letterSpacing: 2, color: t.gold, fontWeight: '700' },
  verseTe: { fontFamily: t.serif, fontSize: 16, lineHeight: 25, color: t.ink, marginTop: 10 },
  verseEn: { fontFamily: t.serif, fontSize: 14, lineHeight: 21, color: t.muted, marginTop: 8 },
  verseRef: { fontSize: 11, letterSpacing: 1, color: t.plum, marginTop: 10, fontWeight: '700' },
  chipScroll: { marginTop: 14 },
  chip: {
    borderWidth: 1, borderColor: t.border, backgroundColor: t.white,
    paddingHorizontal: 14, paddingVertical: 7, marginRight: 8,
  },
  chipActive: { backgroundColor: t.plum, borderColor: t.plum },
  chipText: { fontSize: 13, color: t.plum, fontWeight: '600' },
  chipTextActive: { color: t.ivory },
  letter: {
    borderWidth: 1, borderColor: t.border, backgroundColor: t.white,
    minWidth: 36, paddingVertical: 7, marginRight: 6, alignItems: 'center',
  },
  status: { alignItems: 'center', paddingVertical: 40, gap: 12 },
  statusText: { color: t.muted, fontSize: 14 },
  errorText: { color: '#A33B3B', fontSize: 14, textAlign: 'center' },
  retry: { borderWidth: 1, borderColor: t.plum, paddingHorizontal: 18, paddingVertical: 9 },
  retryText: { color: t.plum, fontWeight: '700' },
  emptyTitle: { fontFamily: t.serif, fontSize: 18, color: t.plum },
  songGrid: { flexDirection: 'column', gap: 10, marginTop: 14 },
  songCard: {
    width: '100%', flexDirection: 'row', gap: 12, borderWidth: 1,
    borderColor: t.border, backgroundColor: t.white, padding: 12,
  },
  songCardBody: { flex: 1, minWidth: 0 },
  songIcon: {
    width: 36, height: 36, backgroundColor: t.plum,
    alignItems: 'center', justifyContent: 'center',
  },
  songIconText: { fontFamily: t.serif, fontSize: 18, fontWeight: '700', color: t.gold },
  songTitle: {
    fontFamily: t.serif, fontSize: 15, color: t.ink,
    lineHeight: 20, fontWeight: '700',
  },
  songSub: { fontSize: 11, color: t.muted, marginTop: 4, textTransform: 'uppercase', letterSpacing: 0.5 },
  cardFooter: { flexDirection: 'row', flexWrap: 'wrap', alignItems: 'center', gap: 6, paddingTop: 8 },
  langPill: {
    fontSize: 8, letterSpacing: 1.2, color: t.plum, fontWeight: '700',
    borderWidth: 1, borderColor: t.border, paddingHorizontal: 5, paddingVertical: 2,
    overflow: 'hidden',
  },
  newPill: {
    fontSize: 8, letterSpacing: 1.2, color: t.white, fontWeight: '800',
    backgroundColor: t.gold, paddingHorizontal: 5, paddingVertical: 3, overflow: 'hidden',
  },
  songMeta: { fontSize: 8, letterSpacing: 1.2, color: t.gold, fontWeight: '700', flexShrink: 1 },
  skeletonCard: { opacity: 0.65 },
  skeletonIcon: { width: 36, height: 36, backgroundColor: t.border },
  skeletonLine: { height: 13, backgroundColor: t.border, marginTop: 12 },
  loadingMore: { textAlign: 'center', color: t.muted, fontSize: 13, marginTop: 20 },
  viewAllBtn: {
    alignSelf: 'center', backgroundColor: t.plum, marginTop: 24,
    paddingHorizontal: 32, paddingVertical: 14, alignItems: 'center', minHeight: 48,
  },
  viewAllText: { fontFamily: t.serif, fontSize: 16, fontWeight: '700', color: t.ivory },
  viewAllSub: { fontSize: 10, letterSpacing: 1.5, color: t.gold, marginTop: 3, fontWeight: '700' },
  footer: { alignItems: 'center', marginTop: 36 },
  footerBrand: { fontFamily: t.serif, fontSize: 18, color: t.plum, fontWeight: '700' },
  footerSub: { fontSize: 9, letterSpacing: 2, color: t.gold, marginTop: 4 },
  menuBackdrop: { flex: 1, backgroundColor: 'rgba(36,16,63,0.45)', justifyContent: 'flex-start' },
  menuSheet: {
    backgroundColor: t.ivory, marginTop: 90, marginHorizontal: 20,
    borderWidth: 1, borderColor: t.border, borderTopWidth: 2, borderTopColor: t.gold,
    padding: 18,
  },
  menuRow: { paddingVertical: 13, borderBottomWidth: 1, borderBottomColor: t.border },
  menuLabel: { fontSize: 16, color: t.ink },
  sectionHead: {
    flexDirection: 'row', justifyContent: 'space-between',
    alignItems: 'baseline', marginTop: 20,
  },
  sectionSub: { fontFamily: t.serif, fontSize: 12, color: t.muted, fontStyle: 'italic' },
  trendCard: {
    width: 150, borderWidth: 1, borderColor: t.border,
    backgroundColor: t.white, padding: 12, marginRight: 10, minHeight: 132,
  },
  artistCard: {
    width: 132, borderWidth: 1, borderColor: t.border,
    backgroundColor: t.white, padding: 12, marginRight: 10,
  },
  artistAvatar: {
    width: 40, height: 40, borderRadius: 20, backgroundColor: t.plum,
    alignItems: 'center', justifyContent: 'center',
  },
  artistInitial: { fontFamily: t.serif, fontSize: 16, fontWeight: '700', color: t.gold },
  artistName: { fontFamily: t.serif, fontSize: 14, fontWeight: '700', color: t.ink, marginTop: 8 },
  artistCount: { fontSize: 9, letterSpacing: 1.2, color: t.gold, fontWeight: '700', marginTop: 3 },
  artistFilterRow: {
    flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', marginTop: 16,
  },
  artistFilterText: { fontFamily: t.serif, fontSize: 15, color: t.ink, flexShrink: 1 },
});
}
