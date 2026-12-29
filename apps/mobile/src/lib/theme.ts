// Editorial hymnal palette, matching the web app.
export const theme = {
  ivory: '#FAF6EE',
  plum: '#32165C',
  deepPlum: '#24103F',
  gold: '#B08A3C',
  goldLight: '#D8B66C',
  ink: '#2B2135',
  muted: '#77717F',
  border: '#E3D9C6',
  white: '#FFFFFF',
  serif: 'serif',
} as const;

// Dark editorial palette: deep plum ground, ivory text, gold kept.
export const darkTheme = {
  ivory: '#180E21',
  plum: '#4A2A63',
  deepPlum: '#120A1A',
  gold: '#D8B66C',
  goldLight: '#D8B66C',
  ink: '#F3EAD8',
  muted: '#B3A1BE',
  border: '#3D2A52',
  white: '#241631',
  serif: 'serif',
} as const;

export type Palette = { [K in keyof typeof theme]: string };
