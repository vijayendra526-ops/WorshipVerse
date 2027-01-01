'use client';

import { useEffect, useState } from 'react';
import { Moon, Sun } from 'lucide-react';

export const THEME_STORAGE_KEY = 'wv-theme';

export function syncThemeColor(theme: 'light' | 'dark') {
  const color = theme === 'dark' ? '#180E21' : '#FAF6EE';
  document.documentElement.style.backgroundColor = color;
  document
    .querySelectorAll('meta[name="theme-color"]')
    .forEach((meta) => meta.setAttribute('content', color));
}

export function applyTheme(theme: 'light' | 'dark') {
  document.documentElement.dataset.theme = theme;
  syncThemeColor(theme);
  try {
    localStorage.setItem(THEME_STORAGE_KEY, theme);
  } catch {
    // Private mode: theme still applies for this session.
  }
}

export function currentTheme(): 'light' | 'dark' {
  return document.documentElement.dataset.theme === 'dark'
    ? 'dark'
    : 'light';
}

// Sun/moon toggle. The initial theme is set before paint by the
// inline script in the root layout (saved choice, else system).
export default function ThemeToggle({
  className = '',
  showLabel = false,
}: {
  className?: string;
  showLabel?: boolean;
}) {
  const [theme, setTheme] = useState<'light' | 'dark'>('light');

  useEffect(() => {
    setTheme(currentTheme());
    // Re-sync browser chrome in case hydration re-added a meta.
    syncThemeColor(currentTheme());
    const observer = new MutationObserver(() =>
      setTheme(currentTheme())
    );
    observer.observe(document.documentElement, {
      attributes: true,
      attributeFilter: ['data-theme'],
    });
    return () => observer.disconnect();
  }, []);

  const dark = theme === 'dark';
  return (
    <button
      type="button"
      onClick={() => applyTheme(dark ? 'light' : 'dark')}
      aria-label={dark ? 'Switch to light mode' : 'Switch to dark mode'}
      aria-pressed={dark}
      title={dark ? 'Light mode' : 'Dark mode'}
      className={`inline-flex min-h-[44px] min-w-[44px] items-center justify-center gap-2 rounded-full border border-[#C9B995] bg-[#FFFDF8] px-3 text-base text-[#2E1537] hover:border-[#2E1537] ${className}`}
    >
      {dark ? (
        <Sun aria-hidden="true" size={24} strokeWidth={1.5} />
      ) : (
        <Moon aria-hidden="true" size={24} strokeWidth={1.5} />
      )}
      {showLabel && (
        <span className="font-serif text-base">
          {dark ? 'Light mode' : 'Dark mode'}
        </span>
      )}
    </button>
  );
}
