
'use client';

import Link from 'next/link';
import { usePathname } from 'next/navigation';
import {
  LayoutDashboard,
  Music2,
  CirclePlus,
  Inbox,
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
    label: 'Song Requests',
    href: '/admin/requests',
    icon: Inbox,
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

    return pathname === href || pathname.startsWith(`${href}/`);
  }

  return (
    <nav
      aria-label="Admin navigation"
      className="mt-3 gap-1 px-1 md:mt-7 md:gap-2 md:px-3"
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
            className={`relative flex min-h-[44px] min-w-0 flex-col items-center justify-center gap-1.5 border px-1 py-2.5 text-center text-[9px] leading-tight font-medium tracking-normal uppercase transition-colors md:flex-row md:justify-start md:gap-3 md:px-4 md:py-3 md:text-left md:text-[12px] md:leading-normal md:tracking-[0.14em] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35] ${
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

            <span className="max-w-full break-words [overflow-wrap:anywhere] md:[overflow-wrap:normal]">
              {item.label}
            </span>

            {active && (
              <span className="ml-auto hidden h-1.5 w-1.5 rounded-full bg-[#D8B66C] md:block" />
            )}
          </Link>
        );
      })}
    </nav>
  );
}
