// First-visit skeleton: songs-first shape (search, verse, cards)
// so the page never looks blank while the library loads.
export default function Loading() {
  return (
    <main
      className="min-h-screen bg-[#FAF6EE] text-[#2E1537]"
      role="status"
      aria-label="Loading WorshipVerse songs"
    >
      <span className="sr-only">Loading songs...</span>
      <div aria-hidden="true" className="mx-auto max-w-5xl px-5 pt-6 sm:px-8">
        <div className="flex items-start justify-between">
          <div>
            <div className="h-6 w-40 animate-pulse bg-[#E7DCC8]" />
            <div className="mt-2 h-3 w-28 animate-pulse bg-[#EFE6D2]" />
          </div>
          <div className="h-10 w-24 animate-pulse rounded-full bg-[#E7DCC8]" />
        </div>
        <div className="mt-8 h-3 w-36 animate-pulse bg-[#EFE6D2]" />
        <div className="mt-3 h-16 animate-pulse rounded-2xl border border-[#E7DCC8] bg-[#FFFDF8]" />
        <div className="mt-6 h-36 animate-pulse rounded-3xl bg-[#E7DCC8]" />
        <div className="mt-8 grid grid-cols-1 gap-2.5 sm:grid-cols-2 sm:gap-4 lg:grid-cols-3">
          {Array.from({ length: 6 }).map((_, index) => (
            <div
              key={index}
              className="animate-pulse rounded-2xl border border-[#E7DCC8] bg-[#FFFDF8] p-4"
            >
              <div className="h-10 w-10 rounded-xl bg-[#E7DCC8]" />
              <div className="mt-3 h-4 w-11/12 bg-[#E7DCC8]" />
              <div className="mt-2 h-4 w-2/3 bg-[#EFE6D2]" />
              <div className="mt-3 h-3 w-1/2 bg-[#EFE6D2]" />
            </div>
          ))}
        </div>
      </div>
    </main>
  );
}
