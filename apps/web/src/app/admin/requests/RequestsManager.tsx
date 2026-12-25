'use client';

import { useMemo, useState } from 'react';
import {
  CalendarDays,
  Check,
  Inbox,
  LoaderCircle,
  RotateCcw,
  Trash2,
} from 'lucide-react';
import { createClient } from '@/lib/supabase/client';

export type SongRequest = {
  id: string;
  name: string | null;
  song_name: string | null;
  language: string | null;
  message: string | null;
  status: string | null;
  created_at: string | null;
};

type StatusFilter = 'all' | 'new' | 'done';

function isDone(request: SongRequest) {
  return request.status === 'done';
}

function languageLabel(language: string | null) {
  if (!language) return null;
  if (language === 'te') return 'Telugu';
  if (language === 'en') return 'English';
  return language;
}

export default function RequestsManager({
  initialRequests,
}: {
  initialRequests: SongRequest[];
}) {
  const [requests, setRequests] = useState(initialRequests);
  const [filter, setFilter] = useState<StatusFilter>('all');
  const [busyId, setBusyId] = useState<string | null>(null);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);

  const counts = useMemo(
    () => ({
      all: requests.length,
      new: requests.filter((request) => !isDone(request)).length,
      done: requests.filter(isDone).length,
    }),
    [requests]
  );

  const visible = useMemo(() => {
    if (filter === 'all') return requests;
    return requests.filter((request) =>
      filter === 'done' ? isDone(request) : !isDone(request)
    );
  }, [filter, requests]);

  async function toggleStatus(request: SongRequest) {
    if (busyId) return;

    const nextStatus = isDone(request) ? 'new' : 'done';
    const previous = requests;

    setErrorMessage(null);
    setBusyId(request.id);
    setRequests((current) =>
      current.map((item) =>
        item.id === request.id ? { ...item, status: nextStatus } : item
      )
    );

    const supabase = createClient();
    const { error } = await supabase
      .from('song_requests')
      .update({ status: nextStatus })
      .eq('id', request.id);

    setBusyId(null);

    if (error) {
      setRequests(previous);
      setErrorMessage(
        `Could not update this request. Please try again. (${error.message})`
      );
    }
  }

  async function deleteRequest(request: SongRequest) {
    if (busyId) return;

    const confirmed = window.confirm(
      `Delete the request for “${request.song_name || 'this song'}”? This cannot be undone.`
    );
    if (!confirmed) return;

    const previous = requests;

    setErrorMessage(null);
    setBusyId(request.id);
    setRequests((current) =>
      current.filter((item) => item.id !== request.id)
    );

    const supabase = createClient();
    const { error } = await supabase
      .from('song_requests')
      .delete()
      .eq('id', request.id);

    setBusyId(null);

    if (error) {
      setRequests(previous);
      setErrorMessage(
        `Could not delete this request. Please try again. (${error.message})`
      );
    }
  }

  return (
    <div className="min-w-0">
      {/* Filter */}
      <div
        role="group"
        aria-label="Filter requests by status"
        className="flex flex-wrap gap-px border border-[#DDD2BE] bg-[#DDD2BE]"
      >
        {(
          [
            { value: 'all', label: 'All' },
            { value: 'new', label: 'New' },
            { value: 'done', label: 'Done' },
          ] as { value: StatusFilter; label: string }[]
        ).map((option) => {
          const active = filter === option.value;

          return (
            <button
              key={option.value}
              type="button"
              aria-pressed={active}
              onClick={() => setFilter(option.value)}
              className={`min-h-[44px] flex-1 px-4 py-2.5 text-[11px] font-semibold tracking-[0.14em] uppercase transition-colors focus-visible:outline-2 focus-visible:-outline-offset-2 focus-visible:outline-[#A87F35] sm:flex-none sm:px-6 ${
                active
                  ? 'bg-[#2E1537] text-[#FAF6EE]'
                  : 'bg-[#FFFDF8] text-[#5C4A63] hover:bg-[#F3ECDD] hover:text-[#2E1537]'
              }`}
            >
              {option.label} ({counts[option.value]})
            </button>
          );
        })}
      </div>

      {errorMessage && (
        <p
          role="alert"
          className="mt-4 border border-[#D8A7A7] bg-[#F9EFEA] p-4 text-sm text-[#9B2C2C]"
        >
          {errorMessage}
        </p>
      )}

      {visible.length === 0 ? (
        <div className="mt-6 border border-[#DDD2BE] bg-[#FFFDF8] p-9 text-center">
          <Inbox size={30} className="mx-auto text-[#A87F35]" />

          <h3 className="mt-3 font-serif text-xl font-bold text-[#2E1537]">
            {requests.length === 0
              ? 'No Song Requests Yet'
              : filter === 'done'
                ? 'No Completed Requests'
                : 'No New Requests'}
          </h3>

          <p className="mt-2 text-sm text-[#5C4A63]">
            {requests.length === 0
              ? 'When visitors request a song, it will appear here.'
              : 'Try another filter to see the other requests.'}
          </p>
        </div>
      ) : (
        <ul className="mt-6 divide-y divide-[#DDD2BE] border border-[#DDD2BE] bg-[#FFFDF8]">
          {visible.map((request) => {
            const done = isDone(request);
            const busy = busyId === request.id;
            const language = languageLabel(request.language);

            return (
              <li
                key={request.id}
                className="p-5 transition-colors hover:bg-[#F3ECDD] sm:px-6"
              >
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div className="min-w-0">
                    <h3 className="font-serif text-lg font-bold break-words text-[#2E1537]">
                      {request.song_name || 'Untitled request'}
                    </h3>

                    <p className="mt-1 text-xs text-[#5C4A63]">
                      {request.name ? `Requested by ${request.name}` : 'Anonymous'}
                      {language ? ` · ${language}` : ''}
                    </p>
                  </div>

                  <span
                    className={`inline-block shrink-0 border px-2.5 py-1 text-[10px] font-semibold tracking-[0.14em] uppercase ${
                      done
                        ? 'border-[#DDD2BE] bg-[#F3ECDD] text-[#8A7A68]'
                        : 'border-[#A87F35] bg-[#FAF6EE] text-[#6B2D4F]'
                    }`}
                  >
                    {done ? 'Done' : 'New'}
                  </span>
                </div>

                {request.message && (
                  <p className="mt-3 text-sm leading-6 break-words whitespace-pre-line text-[#5C4A63]">
                    {request.message}
                  </p>
                )}

                <div className="mt-4 flex flex-wrap items-center justify-between gap-3">
                  <span className="flex items-center gap-1.5 text-[11px] text-[#8A7A68]">
                    <CalendarDays size={13} />
                    {request.created_at
                      ? new Date(request.created_at).toLocaleDateString(
                          'en-IN',
                          {
                            day: '2-digit',
                            month: 'short',
                            year: 'numeric',
                            timeZone: 'UTC',
                          }
                        )
                      : '—'}
                  </span>

                  <div className="flex flex-wrap gap-2">
                    <button
                      type="button"
                      disabled={busy}
                      onClick={() => toggleStatus(request)}
                      className="inline-flex min-h-[40px] items-center gap-1.5 border border-[#2E1537] px-3 py-2 text-xs font-semibold text-[#2E1537] transition-colors hover:bg-[#2E1537] hover:text-[#FAF6EE] disabled:cursor-wait disabled:opacity-60 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                    >
                      {busy ? (
                        <LoaderCircle size={14} className="animate-spin" />
                      ) : done ? (
                        <RotateCcw size={14} />
                      ) : (
                        <Check size={14} />
                      )}
                      {done ? 'Reopen' : 'Mark Done'}
                    </button>

                    <button
                      type="button"
                      disabled={busy}
                      onClick={() => deleteRequest(request)}
                      className="inline-flex min-h-[40px] items-center gap-1.5 border border-[#D8A7A7] px-3 py-2 text-xs font-semibold text-[#9B2C2C] transition-colors hover:bg-[#F9EFEA] disabled:cursor-wait disabled:opacity-60 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#A87F35]"
                    >
                      <Trash2 size={14} />
                      Delete
                    </button>
                  </div>
                </div>
              </li>
            );
          })}
        </ul>
      )}
    </div>
  );
}
