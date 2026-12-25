
'use client';

import Link from 'next/link';
import { usePathname } from 'next/navigation';
import {
  LayoutDashboard,
  Music2,
  CirclePlus,
} from 'lucide-react';

const navigation = [
  {
    label: 'Dashboard',
    href: '/admin',
    icon: LayoutDashboard,
  },
  {
    label: 'Manage Songs',
    href: '/admin/songs',
    icon: Music2,
  },
  {
    label: 'Publish Song',
    href: '/admin/songs/new',
    icon: CirclePlus,
  },
];

export default function AdminNav() {
  const currentPath = usePathname() || '/admin';
  const pathname =
    currentPath.replace(/\/+$/, '') || '/';

  function isActive(href: string) {
    if (href === '/admin') {
      return pathname === '/admin';
    }

    if (href === '/admin/songs/new') {
      return (
        pathname === href ||
        pathname.startsWith(`${href}/`)
      );
    }

    if (href === '/admin/songs') {
      return (
        pathname.startsWith('/admin/songs') &&
        !pathname.startsWith('/admin/songs/new')
      );
    }

    return false;
  }

  return (
    <nav
      aria-label="Admin navigation"
      className="mt-7 gap-2 px-2 md:px-3"
      style={{
        display: 'flex',
        flexDirection: 'column',
      }}
    >
      {navigation.map((item) => {
        const Icon = item.icon;
        const active = isActive(item.href);

        return (
          <Link
            key={item.href}
            href={item.href}
            title={item.label}
            aria-current={active ? 'page' : undefined}
            className={`relative flex min-h-[44px] flex-col items-center justify-center gap-2 border px-2 py-3 text-center text-[10px] font-medium tracking-[0.08em] uppercase transition-colors md:flex-row md:justify-start md:gap-3 md:px-4 md:text-left md:text-[12px] md:tracking-[0.14em] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] ${
              active
                ? 'border-[#5C4A63] bg-[#43204F] text-[#FAF6EE]'
                : 'border-transparent text-[#D9CBDD] hover:bg-[#43204F] hover:text-[#FAF6EE]'
            }`}
          >
            {active && (
              <span className="absolute top-0 bottom-0 left-0 w-[3px] bg-[#D8B66C]" />
            )}

            <Icon
              size={19}
              strokeWidth={active ? 2.3 : 1.8}
              className="shrink-0"
            />

            <span>{item.label}</span>

            {active && (
              <span className="ml-auto hidden h-1.5 w-1.5 rounded-full bg-[#D8B66C] md:block" />
            )}
          </Link>
        );
      })}
    </nav>
  );
}
