
import { Suspense } from 'react';
import { LoaderCircle, Music2 } from 'lucide-react';
import EditSongClient from './EditSongClient';

export default function EditSongPage() {
  return (
    <Suspense
      fallback={
        <main className="flex min-h-[75vh] min-w-0 items-center justify-center bg-[#FAF6EE] px-5 py-12 text-[#2E1537]">
          <div
            role="status"
            className="w-full max-w-md border border-[#DDD2BE] bg-[#FFFDF8] text-[#2E1537] border-t-2 border-t-[#A87F35] p-8 text-center"
          >
            <div className="mx-auto flex justify-center text-[#A87F35]">
              <Music2 size={28} />
            </div>

            <h1 className="mt-5 font-serif text-2xl font-bold">
              Edit Worship Song
            </h1>

            <p className="mt-2 text-sm text-[#5C4A63]">
              Preparing your song details...
            </p>

            <LoaderCircle
              size={22}
              className="mx-auto mt-6 animate-spin text-[#A87F35]"
            />

            <span className="sr-only">
              Loading song editor
            </span>
          </div>
        </main>
      }
    >
      <EditSongClient />
    </Suspense>
  );
}
