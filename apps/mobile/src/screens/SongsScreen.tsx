import React, { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import {
  View, Text, ScrollView, StyleSheet, TouchableOpacity, TextInput,
  Keyboard, ActivityIndicator, Alert, Modal,
  type ScrollViewInstance,
} from 'react-native';
import {
  ExpoSpeechRecognitionModule, useSpeechRecognitionEvent,
} from 'expo-speech-recognition';
import Sanscript from '@indic-transliteration/sanscript';
import { getOfflineSongs, syncOfflineSongs } from '../lib/offlineSongs';
import { theme } from '../lib/theme';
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

const CATEGORIES = ['All', 'Christmas', 'Praise', 'Worship'];

// Songs shown at first, and added each time the reader scrolls
// near the end of the list.
const PAGE_SIZE = 10;

export default function SongsScreen({ language = 'te', initialSearch = '', onBack, menuItems }: Props) {
  const [activeLanguage, setActiveLanguage] = useState<Language>(language);
  const [songs, setSongs] = useState<Song[]>([]);
  const [search, setSearch] = useState(initialSearch);
  const [suggestOpen, setSuggestOpen] = useState(false);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [selectedSong, setSelectedSong] = useState<Song | null>(null);
  const [isListening, setIsListening] = useState(false);
  const [sort, setSort] = useState<'latest' | 'az'>('latest');
  const [category, setCategory] = useState('All');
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
      const updated = await syncOfflineSongs();
      setSongs(updated.filter((s) => s.language === activeLanguage));
      setError('');
    } catch {
      if (cached.length === 0) {
        setSongs([]);
        setError('Unable to load songs. Please check your internet connection.');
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

  const filtered = useMemo(() => {
    let list = songs;
    if (search.trim()) list = list.filter((s) => matches(s, terms));
    if (category !== 'All') list = list.filter((s) => s.category === category);
    if (chordsOnly) list = list.filter((s) => !!s.chords);
    if (letter) list = list.filter((s) => s.title.trim()[0]?.toUpperCase() === letter);
    return [...list].sort((a, b) => sort === 'az'
      ? a.title.localeCompare(b.title)
      : (b.created_at ?? '').localeCompare(a.created_at ?? ''));
  }, [songs, search, terms, category, chordsOnly, letter, sort]);

  // Any search/filter/sort change starts again from the first page.
  useEffect(() => {
    setVisibleCount(PAGE_SIZE);
    setShowAllSongs(false);
  }, [search, category, chordsOnly, letter, sort, activeLanguage]);

  const isDefaultView =
    !search.trim() && category === 'All' && !chordsOnly && !letter && sort === 'latest';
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
            style={styles.searchInput}
            placeholder={isTe ? 'పాట పేరు వెతకండి...' : 'Search songs by title...'}
            placeholderTextColor={theme.muted}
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
              <ActivityIndicator size="large" color={theme.plum} />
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
                  <View style={styles.songIcon}><Text style={styles.songIconText}>♪</Text></View>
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

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: theme.ivory },
  header: {
    paddingTop: 48, paddingBottom: 14, paddingHorizontal: 20,
    flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between',
  },
  headerSpacer: { width: 28 },
  headerAction: { color: theme.plum, fontSize: 22, width: 28, textAlign: 'center' },
  brand: { alignItems: 'center' },
  brandName: { fontFamily: theme.serif, fontSize: 24, fontWeight: '700', color: theme.plum },
  brandSub: {
    fontFamily: 'serif', fontSize: 9, letterSpacing: 2, color: theme.gold, marginTop: 2 },
  goldRule: { height: 2, backgroundColor: theme.gold, marginHorizontal: 20 },
  content: { paddingHorizontal: 20, paddingTop: 16, paddingBottom: 32 },
  searchRow: {
    flexDirection: 'row', alignItems: 'center',
    borderWidth: 1, borderColor: theme.border, backgroundColor: theme.white,
  },
  searchInput: { flex: 1, paddingHorizontal: 14, paddingVertical: 12, fontSize: 16, color: theme.ink },
  clearBtn: { paddingHorizontal: 10 },
  clearText: { color: theme.muted, fontSize: 15 },
  voiceBtn: { paddingHorizontal: 12, paddingVertical: 10 },
  voiceText: { fontSize: 17 },
  listening: { color: theme.plum, fontSize: 13, marginTop: 8 },
  suggestBox: { borderWidth: 1, borderTopWidth: 0, borderColor: theme.border, backgroundColor: theme.white },
  suggestRow: { paddingHorizontal: 14, paddingVertical: 10, borderBottomWidth: 1, borderBottomColor: theme.border },
  suggestTitle: {
    fontFamily: 'serif', fontSize: 16, color: theme.ink },
  suggestSub: { fontSize: 12, color: theme.muted, marginTop: 2 },
  suggestEmpty: { padding: 14, color: theme.muted, fontSize: 14 },
  tabs: { flexDirection: 'row', marginTop: 16, borderWidth: 1, borderColor: theme.plum },
  tab: { flex: 1, paddingVertical: 10, alignItems: 'center' },
  tabActive: { backgroundColor: theme.plum },
  tabText: { fontSize: 15, color: theme.plum, fontWeight: '600' },
  tabTextActive: { color: theme.ivory },
  verseBox: {
    marginTop: 18, borderWidth: 1, borderColor: theme.border,
    borderTopWidth: 2, borderTopColor: theme.gold,
    backgroundColor: theme.white, padding: 16,
  },
  smallCaps: { fontSize: 10, letterSpacing: 2, color: theme.gold, fontWeight: '700' },
  verseTe: { fontFamily: theme.serif, fontSize: 16, lineHeight: 25, color: theme.ink, marginTop: 10 },
  verseEn: { fontFamily: theme.serif, fontSize: 14, lineHeight: 21, color: theme.muted, marginTop: 8 },
  verseRef: { fontSize: 11, letterSpacing: 1, color: theme.plum, marginTop: 10, fontWeight: '700' },
  chipScroll: { marginTop: 14 },
  chip: {
    borderWidth: 1, borderColor: theme.border, backgroundColor: theme.white,
    paddingHorizontal: 14, paddingVertical: 7, marginRight: 8,
  },
  chipActive: { backgroundColor: theme.plum, borderColor: theme.plum },
  chipText: { fontSize: 13, color: theme.plum, fontWeight: '600' },
  chipTextActive: { color: theme.ivory },
  letter: {
    borderWidth: 1, borderColor: theme.border, backgroundColor: theme.white,
    minWidth: 36, paddingVertical: 7, marginRight: 6, alignItems: 'center',
  },
  status: { alignItems: 'center', paddingVertical: 40, gap: 12 },
  statusText: { color: theme.muted, fontSize: 14 },
  errorText: { color: '#A33B3B', fontSize: 14, textAlign: 'center' },
  retry: { borderWidth: 1, borderColor: theme.plum, paddingHorizontal: 18, paddingVertical: 9 },
  retryText: { color: theme.plum, fontWeight: '700' },
  emptyTitle: { fontFamily: theme.serif, fontSize: 18, color: theme.plum },
  songGrid: { flexDirection: 'row', flexWrap: 'wrap', gap: 10, marginTop: 14 },
  songCard: {
    width: '48.5%', borderWidth: 1, borderColor: theme.border,
    backgroundColor: theme.white, padding: 12, minHeight: 158,
  },
  songIcon: {
    width: 36, height: 36, backgroundColor: theme.plum,
    alignItems: 'center', justifyContent: 'center',
  },
  songIconText: { fontFamily: theme.serif, fontSize: 18, color: theme.gold },
  songTitle: {
    fontFamily: theme.serif, fontSize: 15, color: theme.ink,
    lineHeight: 20, fontWeight: '700', marginTop: 10, minHeight: 40,
  },
  songSub: { fontSize: 11, color: theme.muted, marginTop: 4, textTransform: 'uppercase', letterSpacing: 0.5 },
  cardFooter: { flexDirection: 'row', flexWrap: 'wrap', alignItems: 'center', gap: 6, marginTop: 'auto', paddingTop: 12 },
  langPill: {
    fontSize: 8, letterSpacing: 1.2, color: theme.plum, fontWeight: '700',
    borderWidth: 1, borderColor: theme.border, paddingHorizontal: 5, paddingVertical: 2,
    overflow: 'hidden',
  },
  newPill: {
    fontSize: 8, letterSpacing: 1.2, color: theme.white, fontWeight: '800',
    backgroundColor: theme.gold, paddingHorizontal: 5, paddingVertical: 3, overflow: 'hidden',
  },
  songMeta: { fontSize: 8, letterSpacing: 1.2, color: theme.gold, fontWeight: '700', flexShrink: 1 },
  skeletonCard: { opacity: 0.65 },
  skeletonIcon: { width: 36, height: 36, backgroundColor: theme.border },
  skeletonLine: { height: 13, backgroundColor: theme.border, marginTop: 12 },
  loadingMore: { textAlign: 'center', color: theme.muted, fontSize: 13, marginTop: 20 },
  viewAllBtn: {
    alignSelf: 'center', backgroundColor: theme.plum, marginTop: 24,
    paddingHorizontal: 32, paddingVertical: 14, alignItems: 'center', minHeight: 48,
  },
  viewAllText: { fontFamily: theme.serif, fontSize: 16, fontWeight: '700', color: theme.ivory },
  viewAllSub: { fontSize: 10, letterSpacing: 1.5, color: theme.gold, marginTop: 3, fontWeight: '700' },
  footer: { alignItems: 'center', marginTop: 36 },
  footerBrand: { fontFamily: theme.serif, fontSize: 18, color: theme.plum, fontWeight: '700' },
  footerSub: { fontSize: 9, letterSpacing: 2, color: theme.gold, marginTop: 4 },
  menuBackdrop: { flex: 1, backgroundColor: 'rgba(36,16,63,0.45)', justifyContent: 'flex-start' },
  menuSheet: {
    backgroundColor: theme.ivory, marginTop: 90, marginHorizontal: 20,
    borderWidth: 1, borderColor: theme.border, borderTopWidth: 2, borderTopColor: theme.gold,
    padding: 18,
  },
  menuRow: { paddingVertical: 13, borderBottomWidth: 1, borderBottomColor: theme.border },
  menuLabel: { fontSize: 16, color: theme.ink },
});
