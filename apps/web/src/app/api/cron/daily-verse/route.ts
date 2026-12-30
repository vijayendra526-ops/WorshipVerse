import { createClient } from '@supabase/supabase-js';
import { NextResponse } from 'next/server';
import { sendNotification, setVapidDetails } from 'web-push';
import { verseOfDay } from '@/lib/verses';


// Vercel Cron: 00:30 UTC = 6:00 AM IST daily (see vercel.json).
// Vercel sends "Authorization: Bearer <CRON_SECRET>" automatically.
export async function GET(request: Request) {
  const secret = process.env.CRON_SECRET;
  if (!secret || request.headers.get('authorization') !== `Bearer ${secret}`) {
    return NextResponse.json({ error: 'unauthorized' }, { status: 401 });
  }

  const publicKey = process.env.NEXT_PUBLIC_VAPID_PUBLIC_KEY;
  const privateKey = process.env.VAPID_PRIVATE_KEY;
  if (!publicKey || !privateKey) {
    return NextResponse.json({ error: 'vapid keys not configured' }, { status: 500 });
  }
  setVapidDetails(
    process.env.VAPID_SUBJECT || 'mailto:edith60@muse.ai',
    publicKey,
    privateKey
  );

  // Reading subscriptions needs the service role key (RLS gives anon
  // no select). Falls back to anon, which will return no rows.
  const supabase = createClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.SUPABASE_SERVICE_ROLE_KEY ||
      process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!
  );

  const { data: subscriptions, error } = await supabase
    .from('push_subscriptions')
    .select('endpoint, p256dh, auth');
  if (error) {
    return NextResponse.json({ error: error.message }, { status: 500 });
  }

  // Verse for today in IST (cron runs 00:30 UTC = 06:00 IST same day).
  const istNow = new Date(Date.now() + 5.5 * 60 * 60 * 1000);
  const verse = verseOfDay(istNow);
  const payload = JSON.stringify({
    title: `నేటి వాక్యము · ${verse.reference}`,
    body: verse.telugu,
    url: '/',
  });

  let sent = 0;
  let removed = 0;
  let failed = 0;
  for (const sub of subscriptions ?? []) {
    try {
      await sendNotification(
        { endpoint: sub.endpoint, keys: { p256dh: sub.p256dh, auth: sub.auth } },
        payload,
        { TTL: 12 * 60 * 60 }
      );
      sent += 1;
    } catch (err) {
      const status = (err as { statusCode?: number }).statusCode;
      if (status === 404 || status === 410) {
        // Subscription expired/unsubscribed: clean it up.
        await supabase.from('push_subscriptions').delete().eq('endpoint', sub.endpoint);
        removed += 1;
      } else {
        failed += 1;
      }
    }
  }

  return NextResponse.json({
    ok: true,
    reference: verse.reference,
    total: subscriptions?.length ?? 0,
    sent,
    removed,
    failed,
    serviceRole: Boolean(process.env.SUPABASE_SERVICE_ROLE_KEY),
  });
}
