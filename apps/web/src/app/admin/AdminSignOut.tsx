'use client';

import { useState } from 'react';
import { useRouter } from 'next/navigation';
import { LogOut } from 'lucide-react';
import { createClient } from '@/lib/supabase/client';

export default function AdminSignOut() {
  const router = useRouter();
  const [signingOut, setSigningOut] = useState(false);

  async function handleSignOut() {
    if (signingOut) return;
    setSigningOut(true);

    try {
      const supabase = createClient();
      await supabase.auth.signOut();
    } finally {
      router.push('/');
      router.refresh();
    }
  }

  return (
    <button
      type="button"
      onClick={handleSignOut}
      disabled={signingOut}
      title="Sign Out"
      className="flex min-h-[44px] w-full items-center justify-center gap-3 px-2 py-2.5 text-[#D9CBDD] transition-colors hover:bg-[#43204F] hover:text-[#FAF6EE] disabled:cursor-wait disabled:opacity-60 md:justify-start md:px-4 md:py-3 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
    >
      <LogOut size={18} className="shrink-0" />

      <span className="hidden text-[12px] font-medium tracking-[0.14em] uppercase md:inline">
        {signingOut ? 'Signing Out…' : 'Sign Out'}
      </span>
    </button>
  );
}
