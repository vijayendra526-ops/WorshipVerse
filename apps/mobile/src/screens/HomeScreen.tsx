import React, { useEffect, useState } from 'react';
import { Alert, Modal, StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { theme } from '../lib/theme';
import { supabase } from '../lib/supabase';
import SongsScreen from './SongsScreen';
import ProfileScreen from './ProfileScreen';
import FavouritesScreen from './FavouritesScreen';
import PlaylistsScreen from './PlaylistsScreen';
import SettingsScreen from './SettingsScreen';
import AuthScreen from './AuthScreen';

// Songs-first home, matching the web app: the library is the home screen,
// with Favourites / Playlists / account / Sign Out in the menu.
export default function HomeScreen() {
  const [view, setView] = useState<'songs' | 'auth' | 'profile' | 'favourites' | 'playlists' | 'settings'>('songs');
  const [browseKey, setBrowseKey] = useState(0);
  const [signedIn, setSignedIn] = useState(false);
  const [moreOpen, setMoreOpen] = useState(false);
  const [focusSearchSignal, setFocusSearchSignal] = useState(0);
  useEffect(() => {
    supabase.auth.getSession().then(({ data }) => setSignedIn(!!data.session));
    const { data: l } = supabase.auth.onAuthStateChange((_e, s) => { setSignedIn(!!s); if (s) setView('songs'); });
    return () => l.subscription.unsubscribe();
  }, []);

  const menuItems = [
    { label: 'Favourites', onPress: () => setView('favourites' as const) },
    { label: 'Playlists', onPress: () => setView('playlists' as const) },
    { label: 'My Account', onPress: () => setView('profile' as const) },
    { label: 'Settings', onPress: () => setView('settings' as const) },
    signedIn
      ? { label: 'Sign Out', onPress: () => void handleSignOut() }
      : { label: 'Sign In', onPress: () => setView('auth' as const) },
  ];

  const navItem = (
    label: string, icon: string, active: boolean, onPress: () => void
  ) => (
    <TouchableOpacity
      key={label}
      style={styles.navItem}
      accessibilityRole="button"
      accessibilityLabel={label}
      accessibilityState={{ selected: active }}
      onPress={onPress}
    >
      <Text style={[styles.navIcon, active && styles.navActive]}>{icon}</Text>
      <Text style={[styles.navLabel, active && styles.navLabelActive]}>{label}</Text>
      <View style={[styles.navBar, active && styles.navBarActive]} />
    </TouchableOpacity>
  );

  const bottomNav = (
    <>
      <View style={styles.bottomNav}>
        {navItem('Home', '⌂', view === 'songs', () => setView('songs'))}
        {navItem('Search', '⌕', false, () => {
          setView('songs');
          setFocusSearchSignal((n) => n + 1);
        })}
        {navItem('Favourites', '♥', view === 'favourites', () => setView('favourites'))}
        {navItem('More', '☰', moreOpen, () => setMoreOpen(true))}
      </View>
      <Modal visible={moreOpen} transparent animationType="fade"
        onRequestClose={() => setMoreOpen(false)}>
        <TouchableOpacity style={styles.menuBackdrop} activeOpacity={1}
          onPress={() => setMoreOpen(false)}>
          <View style={styles.menuSheet}>
            <Text style={styles.smallCaps}>MENU</Text>
            {menuItems.map((item) => (
              <TouchableOpacity key={item.label} style={styles.menuRow}
                onPress={() => { setMoreOpen(false); item.onPress(); }}>
                <Text style={styles.menuLabel}>{item.label}</Text>
              </TouchableOpacity>
            ))}
          </View>
        </TouchableOpacity>
      </Modal>
    </>
  );

  if (view === 'auth') return <AuthScreen onBack={() => setView('songs')} />;
  if (view === 'profile') return <ProfileScreen onBack={() => setView('songs')} />;
  if (view === 'favourites') {
    return (
      <View style={styles.root}>
        <FavouritesScreen
          onBack={() => setView('songs')}
          onBrowseSongs={() => { setBrowseKey((k) => k + 1); setView('songs'); }}
        />
        {bottomNav}
      </View>
    );
  }
  if (view === 'playlists') return <PlaylistsScreen onBack={() => setView('songs')} />;
  if (view === 'settings') return <SettingsScreen onBack={() => setView('songs')} />;

  async function handleSignOut() {
    const { error } = await supabase.auth.signOut();
    if (error) Alert.alert('Sign Out Failed', error.message);
  }

  return (
    <View style={styles.root}>
      <SongsScreen
        key={browseKey}
        language="te"
        menuItems={menuItems}
        focusSearchSignal={focusSearchSignal}
      />
      {bottomNav}
    </View>
  );
}

const styles = StyleSheet.create({
  root: { flex: 1 },
  bottomNav: {
    position: 'absolute', left: 0, right: 0, bottom: 0,
    flexDirection: 'row', backgroundColor: theme.ivory,
    borderTopWidth: 1, borderTopColor: theme.border,
    paddingBottom: 18, paddingTop: 6,
  },
  navItem: { flex: 1, alignItems: 'center', minHeight: 52, justifyContent: 'center' },
  navIcon: { fontSize: 20, color: theme.muted },
  navActive: { color: theme.gold },
  navLabel: {
    fontSize: 9, letterSpacing: 1.2, color: theme.muted,
    fontWeight: '700', textTransform: 'uppercase', marginTop: 2,
  },
  navLabelActive: { color: theme.plum },
  navBar: { height: 2, width: 24, marginTop: 4, backgroundColor: 'transparent' },
  navBarActive: { backgroundColor: theme.gold },
  menuBackdrop: {
    flex: 1, backgroundColor: 'rgba(36,16,63,0.45)', justifyContent: 'flex-end',
  },
  menuSheet: {
    backgroundColor: theme.ivory, marginHorizontal: 16, marginBottom: 92,
    borderWidth: 1, borderColor: theme.border,
    borderTopWidth: 2, borderTopColor: theme.gold, padding: 18,
  },
  smallCaps: { fontSize: 10, letterSpacing: 2, color: theme.gold, fontWeight: '700' },
  menuRow: { paddingVertical: 13, borderBottomWidth: 1, borderBottomColor: theme.border },
  menuLabel: { fontSize: 16, color: theme.ink },
});
