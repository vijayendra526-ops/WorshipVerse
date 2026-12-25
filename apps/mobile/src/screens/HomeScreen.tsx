import React, { useState } from 'react';
import { Alert } from 'react-native';
import { supabase } from '../lib/supabase';
import SongsScreen from './SongsScreen';
import ProfileScreen from './ProfileScreen';
import FavouritesScreen from './FavouritesScreen';
import PlaylistsScreen from './PlaylistsScreen';
import SettingsScreen from './SettingsScreen';

// Songs-first home, matching the web app: the library is the home screen,
// with Favourites / Playlists / account / Sign Out in the menu.
export default function HomeScreen() {
  const [view, setView] = useState<'songs' | 'profile' | 'favourites' | 'playlists' | 'settings'>('songs');
  const [browseKey, setBrowseKey] = useState(0);

  if (view === 'profile') return <ProfileScreen onBack={() => setView('songs')} />;
  if (view === 'favourites') {
    return (
      <FavouritesScreen
        onBack={() => setView('songs')}
        onBrowseSongs={() => { setBrowseKey((k) => k + 1); setView('songs'); }}
      />
    );
  }
  if (view === 'playlists') return <PlaylistsScreen onBack={() => setView('songs')} />;
  if (view === 'settings') return <SettingsScreen onBack={() => setView('songs')} />;

  async function handleSignOut() {
    const { error } = await supabase.auth.signOut();
    if (error) Alert.alert('Sign Out Failed', error.message);
  }

  return (
    <SongsScreen
      key={browseKey}
      language="te"
      menuItems={[
        { label: 'Favourites', onPress: () => setView('favourites') },
        { label: 'Playlists', onPress: () => setView('playlists') },
        { label: 'My Account', onPress: () => setView('profile') },
        { label: 'Settings', onPress: () => setView('settings') },
        { label: 'Sign Out', onPress: handleSignOut },
      ]}
    />
  );
}
