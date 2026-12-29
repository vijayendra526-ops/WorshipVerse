'use client';

import Link from 'next/link';
import { usePathname } from 'next/navigation';
import { useState } from 'react';

import ThemeToggle from './ThemeToggle';

// Mobile bottom navigation: Home, Search, Favourites, More.
// Hidden on desktop and in the admin area.
export default function BottomNav() {
  const pathname = usePathname();
  const [moreOpen, setMoreOpen] = useState(false);

  if (pathname?.startsWith('/admin')) return null;

  const items = [
    { label: 'Home', icon: '⌂', href: '/', active: pathname === '/' || pathname === '/songs' },
    { label: 'Search', icon: '⌕', href: '/?focus=search', active: false },
    {
      label: 'Favourites',
      icon: '♥',
      href: '/favourites',
      active: pathname === '/favourites',
    },
  ];

  return (
    <>
      {moreOpen && (
        <div className="fixed inset-0 z-40 md:hidden">
          <button
            type="button"
            aria-label="Close menu"
            className="absolute inset-0 bg-[#24103F]/50"
            onClick={() => setMoreOpen(false)}
          />
          <nav
            aria-label="More"
            className="wv-animate-in absolute inset-x-4 bottom-[calc(74px+env(safe-area-inset-bottom))] border border-[#C9B995] border-t-2 border-t-[#A87F35] bg-[#FFFDF8] p-2"
          >
            {[
              { label: 'Playlists', href: '/playlists' },
              { label: 'Download App', href: '/download' },
              { label: 'Request a Song', href: '/request' },
              { label: 'My Account', href: '/profile' },
            ].map((item) => (
              <Link
                key={item.href}
                href={item.href}
                onClick={() => setMoreOpen(false)}
                className="flex min-h-[48px] items-center px-3 font-serif text-base text-[#2E1537] hover:bg-[#F3ECDD]"
              >
                {item.label}
              </Link>
            ))}
            <div className="border-t border-[#DDD2BE] px-3 py-2">
              <ThemeToggle showLabel />
            </div>
          </nav>
        </div>
      )}

      <nav
        aria-label="Primary"
        className="fixed inset-x-0 bottom-0 z-40 border-t border-[#DDD2BE] bg-[#FAF6EE] pb-[env(safe-area-inset-bottom)] md:hidden"
      >
        <div className="grid grid-cols-4">
          {items.map((item) => (
            <Link
              key={item.label}
              href={item.href}
              aria-current={item.active ? 'page' : undefined}
              onClick={() => setMoreOpen(false)}
              className={`flex min-h-[58px] flex-col items-center justify-center gap-0.5 text-[10px] font-semibold tracking-[0.12em] uppercase ${
                item.active
                  ? 'text-[#2E1537]'
                  : 'text-[#8A7A68]'
              }`}
            >
              <span
                aria-hidden="true"
                className={`text-xl leading-none ${item.active ? 'text-[#A87F35]' : ''}`}
              >
                {item.icon}
              </span>
              {item.label}
              <span
                aria-hidden="true"
                className={`h-0.5 w-6 ${item.active ? 'bg-[#A87F35]' : 'bg-transparent'}`}
              />
            </Link>
          ))}
          <button
            type="button"
            aria-expanded={moreOpen}
            onClick={() => setMoreOpen((open) => !open)}
            className={`flex min-h-[58px] flex-col items-center justify-center gap-0.5 text-[10px] font-semibold tracking-[0.12em] uppercase ${
              moreOpen ? 'text-[#2E1537]' : 'text-[#8A7A68]'
            }`}
          >
            <span
              aria-hidden="true"
              className={`text-xl leading-none ${moreOpen ? 'text-[#A87F35]' : ''}`}
            >
              ☰
            </span>
            More
            <span
              aria-hidden="true"
              className={`h-0.5 w-6 ${moreOpen ? 'bg-[#A87F35]' : 'bg-transparent'}`}
            />
          </button>
        </div>
      </nav>
    </>
  );
}
