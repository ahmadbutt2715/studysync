
import { useMemo, useState } from "react";
import { Link } from "react-router-dom";

const subjects = [
  { label: "All Subjects", value: "all" },
  { label: "Computer Science", value: "cs" },
  { label: "Engineering", value: "engineering" },
  { label: "Business & BBA", value: "business" },
  { label: "Medical", value: "medical" },
];

const courses = [
  {
    code: "CS-201",
    title: "Data Structures & Algorithms",
    resources: 340,
    icon: "terminal",
  },
  {
    code: "EE-312",
    title: "Signals & Systems",
    resources: 215,
    icon: "memory",
  },
  {
    code: "FIN-210",
    title: "Financial Accounting",
    resources: 188,
    icon: "analytics",
  },
];

const initialNotes = [
  {
    id: 1,
    subject: "cs",
    code: "CS-201",
    type: "Lecture Notes",
    title: "Trees, Graphs & Dijkstra's Shortest Path",
    university: "NUST · SEECS",
    semester: "Sem 3",
    uploader: "HAMZA Tariq",
    fileType: "PDF",
    pages: 28,
    size: "3.2 MB",
    verified: true,
    saved: false,
  },
  {
    id: 2,
    subject: "engineering",
    code: "EE-312",
    type: "Past Paper",
    title: "Signals & Systems Solved Midterm 2025",
    university: "FAST-NUCES Lahore",
    semester: "Sem 5",
    uploader: "AYESHA Khan",
    fileType: "PDF",
    pages: 14,
    size: "1.8 MB",
    verified: false,
    saved: false,
  },
  {
    id: 3,
    subject: "business",
    code: "FIN-210",
    type: "Study Guide",
    title: "Corporate Valuation & Cash Flow Ratios",
    university: "IBA Karachi",
    semester: "Sem 4",
    uploader: "Bilal Ahmed",
    fileType: "PDF",
    pages: 19,
    size: "2.4 MB",
    verified: true,
    saved: true,
  },
  {
    id: 4,
    subject: "medical",
    code: "ANAT-102",
    type: "Lecture Slides",
    title: "Upper Limb Brachial Plexus Summary",
    university: "King Edward Medical University",
    semester: "Year 1",
    uploader: "ZAINAB R.",
    fileType: "Slides",
    pages: 36,
    size: "4.7 MB",
    verified: false,
    saved: false,
  },
];

const iconPaths = {
  menu_book: (
    <>
      <path d="M12 7v14" />
      <path d="M3 18V5a2 2 0 0 1 2-2h4a3 3 0 0 1 3 3 3 3 0 0 1 3-3h4a2 2 0 0 1 2 2v13a2 2 0 0 1-2 2h-5a2 2 0 0 0-2 2 2 2 0 0 0-2-2H5a2 2 0 0 1-2-2Z" />
    </>
  ),
  search: (
    <>
      <circle cx="11" cy="11" r="7" />
      <path d="m20 20-4-4" />
    </>
  ),
  tune: (
    <>
      <path d="M4 7h16M4 17h16" />
      <circle cx="9" cy="7" r="2" />
      <circle cx="15" cy="17" r="2" />
    </>
  ),
  notifications: (
    <>
      <path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9" />
      <path d="M10 21h4" />
    </>
  ),
  terminal: (
    <>
      <path d="m4 17 6-6-6-6" />
      <path d="M12 19h8" />
    </>
  ),
  memory: (
    <>
      <rect x="5" y="5" width="14" height="14" rx="2" />
      <path d="M9 9h6v6H9zM9 1v4m6-4v4M9 19v4m6-4v4M1 9h4m-4 6h4m14-6h4m-4 6h4" />
    </>
  ),
  analytics: (
    <>
      <path d="M3 3v18h18" />
      <path d="m7 14 4-4 4 3 6-7" />
    </>
  ),
  bookmark: (
    <path d="M6 4a2 2 0 0 1 2-2h8a2 2 0 0 1 2 2v18l-6-4-6 4z" />
  ),
  home: (
    <path d="m3 10 9-7 9 7v10a1 1 0 0 1-1 1h-5v-7H9v7H4a1 1 0 0 1-1-1z" />
  ),
  school: (
    <>
      <path d="m2 10 10-7 10 7-10 7z" />
      <path d="M6 13v5c4 3 8 3 12 0v-5M22 10v7" />
    </>
  ),
  person: (
    <>
      <circle cx="12" cy="8" r="4" />
      <path d="M5 21a7 7 0 0 1 14 0" />
    </>
  ),
  visibility: (
    <>
      <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12Z" />
      <circle cx="12" cy="12" r="3" />
    </>
  ),
  add: <path d="M12 5v14m-7-7h14" />,
  verified: <path d="m5 12 4 4L19 6" />,
};

function Icon({ name, className = "size-5", strokeWidth = 1.8 }) {
  return (
    <svg
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth={strokeWidth}
      strokeLinecap="round"
      strokeLinejoin="round"
      className={className}
      aria-hidden="true"
    >
      {iconPaths[name]}
    </svg>
  );
}

function SectionHeading({ children, action }) {
  return (
    <div className="flex items-center justify-between gap-3">
      <h2 className="font-display text-headline-md text-on-surface">
        {children}
      </h2>
      {action}
    </div>
  );
}

function CourseCard({ course }) {
  return (
    <button
      type="button"
      className="flex min-h-36 w-[200px] shrink-0 flex-col justify-between gap-3 rounded-lg border border-outline-variant bg-surface p-4 text-left shadow-sm transition-colors duration-state-change hover:border-primary focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary"
    >
      <div className="flex items-center gap-3">
        <div className="flex size-10 shrink-0 items-center justify-center rounded-md bg-primary-container text-primary">
          <Icon name={course.icon} />
        </div>

        <div>
          <p className="font-mono text-mono-sm text-primary">
            {course.code}
          </p>
          <p className="font-body text-label-sm tabular-nums text-on-surface-variant">
            {course.resources} resources
          </p>
        </div>
      </div>

      <h3 className="text-title-md text-on-surface">
        {course.title}
      </h3>
    </button>
  );
}

function NoteCard({ note, onToggleSave }) {
  return (
    <article className="flex flex-col gap-4 rounded-lg border border-outline-variant bg-surface p-4 shadow-sm sm:p-5">
      <header className="flex items-start justify-between gap-3">
        <div className="min-w-0">
          <div className="mb-2 flex flex-wrap items-center gap-2">
            <span className="font-mono text-mono-sm text-primary">
              {note.code} · {note.type}
            </span>

            {note.verified && (
              <span className="inline-flex items-center gap-1 rounded-full bg-success-container px-2 py-1 text-label-sm text-on-success-container">
                <Icon name="verified" className="size-3.5" />
                Verified
              </span>
            )}
          </div>

          <h3 className="text-title-md text-on-surface">
            {note.title}
          </h3>
        </div>

        <button
          type="button"
          onClick={() => onToggleSave(note.id)}
          aria-label={note.saved ? "Remove saved note" : "Save note"}
          aria-pressed={note.saved}
          className={`flex size-9 shrink-0 items-center justify-center rounded-full transition-colors duration-state-change ${
            note.saved
              ? "bg-primary-container text-primary"
              : "bg-surface-container-low text-on-surface-variant hover:bg-primary-container hover:text-primary"
          }`}
        >
          <Icon
            name="bookmark"
            className="size-5"
            strokeWidth={note.saved ? 2.5 : 1.8}
          />
        </button>
      </header>

      <p className="text-body-md text-on-surface-variant">
        {note.university} · {note.semester} · Shared by {note.uploader}
      </p>

      <footer className="flex flex-wrap items-center justify-between gap-3 border-t border-outline-variant pt-3">
        <span className="font-mono text-mono-sm tabular-nums text-on-surface-variant">
          {note.fileType} · {note.pages} pages · {note.size}
        </span>

        <button
          type="button"
          className="inline-flex items-center gap-1.5 rounded-full bg-primary-container px-3 py-1.5 text-label-md text-on-primary-container transition-colors duration-state-change hover:bg-surface-container-high"
        >
          <Icon name="visibility" className="size-4" />
          Preview
        </button>
      </footer>
    </article>
  );
}

export default function Home() {
  const [activeSubject, setActiveSubject] = useState("all");
  const [searchQuery, setSearchQuery] = useState("");
  const [notes, setNotes] = useState(initialNotes);

  const filteredNotes = useMemo(() => {
    const query = searchQuery.trim().toLowerCase();

    return notes.filter((note) => {
      const matchesSubject =
        activeSubject === "all" || note.subject === activeSubject;

      const searchableText = [
        note.code,
        note.type,
        note.title,
        note.university,
        note.semester,
        note.uploader,
      ]
        .join(" ")
        .toLowerCase();

      const matchesSearch =
        !query || searchableText.includes(query);

      return matchesSubject && matchesSearch;
    });
  }, [notes, activeSubject, searchQuery]);

  const toggleSave = (id) => {
    setNotes((previous) =>
      previous.map((note) =>
        note.id === id
          ? { ...note, saved: !note.saved }
          : note
      )
    );
  };

  return (
    <div className="min-h-screen bg-background pb-24 font-body text-on-background">

      {/* Header */}
      <header className="sticky top-0 z-20 border-b border-outline-variant bg-background">
        <div className="mx-auto max-w-5xl px-4 pb-4 pt-5 sm:px-6">

          <div className="flex items-center justify-between gap-4">
            <Link to="/" className="flex items-center gap-2">
              <div className="flex size-9 items-center justify-center rounded-md bg-primary text-on-primary shadow-sm">
                <Icon name="menu_book" />
              </div>

              <div>
                <p className="font-display text-headline-md leading-none text-on-surface">
                  StudySync
                </p>
                <p className="mt-1 text-label-sm text-on-surface-variant">
                  Share Knowledge. Learn Together.
                </p>
              </div>
            </Link>

            <button
              type="button"
              aria-label="Notifications"
              className="flex size-10 items-center justify-center rounded-full border border-outline-variant bg-surface text-on-surface transition-colors duration-state-change hover:bg-primary-container hover:text-primary"
            >
              <Icon name="notifications" />
            </button>
          </div>

          {/* Search */}
          <div className="mt-4 flex items-center gap-2 rounded-md border border-outline-variant bg-surface px-3 py-2.5 shadow-sm transition-colors focus-within:border-primary">
            <Icon
            name="search"
            className="size-5 shrink-0 text-on-surface-variant"
            />

            <input
              type="search"
              value={searchQuery}
              onChange={(event) => setSearchQuery(event.target.value)}
              placeholder="Search courses, topics, or any university..."
              aria-label="Search courses, notes, or universities"
              className="min-w-0 flex-1 border-0 bg-transparent p-0 text-body-md text-on-surface placeholder:text-on-surface-variant focus:outline-none focus:ring-0"
            />

            <button
              type="button"
              aria-label="Filter by semester or resource type"
              className="flex size-8 shrink-0 items-center justify-center rounded-md bg-secondary text-primary transition-colors duration-state-change hover:bg-surface-container-high"
            >
              <Icon name="tune" className="size-4" />
            </button>
          </div>
        </div>
      </header>

      {/* Main */}
      <main className="mx-auto flex max-w-5xl flex-col gap-7 pt-6">

        {/* Subject Filters */}
        <section aria-label="Filter by subject">
          <div className="no-scrollbar flex gap-2 overflow-x-auto px-4 sm:px-6">
            {subjects.map((subject) => {
              const selected = activeSubject === subject.value;

              return (
                <button
                  key={subject.value}
                  type="button"
                  onClick={() => setActiveSubject(subject.value)}
                  aria-pressed={selected}
                  className={`shrink-0 rounded-full px-4 py-2 text-label-md transition-colors duration-state-change ${
                    selected
                      ? "bg-primary text-on-primary"
                      : "border border-outline-variant bg-surface text-on-surface hover:bg-secondary"
                  }`}
                >
                  {subject.label}
                </button>
              );
            })}
          </div>
        </section>

        {/* Browse by Course */}
        <section className="flex flex-col gap-3">
          <div className="flex items-center justify-between px-4 sm:px-6">
            <SectionHeading
              action={
                <button
                  type="button"
                  className="text-label-md text-primary hover:underline"
                >
                  View all
                </button>
              }
            >
              Browse by Course
            </SectionHeading>
          </div>

          <div className="no-scrollbar flex items-stretch gap-3 overflow-x-auto px-4 pb-1 sm:px-6">
            {courses.map((course) => (
              <CourseCard key={course.code} course={course} />
            ))}
          </div>
        </section>

        {/* Recommended Notes */}
        <section className="flex flex-col gap-4 px-4 sm:px-6">
          <SectionHeading
            action={
              <span className="font-mono text-mono-sm tabular-nums text-on-surface-variant">
                {filteredNotes.length}{" "}
                {filteredNotes.length === 1 ? "resource" : "resources"}
              </span>
            }
          >
            Recommended Notes
          </SectionHeading>

          <div className="flex flex-col gap-3">
            {filteredNotes.length > 0 ? (
              filteredNotes.map((note) => (
                <NoteCard
                  key={note.id}
                  note={note}
                  onToggleSave={toggleSave}
                />
              ))
            ) : (
              <div className="rounded-lg border border-outline-variant bg-surface p-8 text-center">
                <p className="text-title-md text-on-surface">
                  No notes found
                </p>
                <p className="mt-1 text-body-md text-on-surface-variant">
                  Try another search term or subject.
                </p>
                <button
                  type="button"
                  onClick={() => {
                    setSearchQuery("");
                    setActiveSubject("all");
                  }}
                  className="mt-4 text-label-md text-primary hover:underline"
                >
                  Clear filters
                </button>
              </div>
            )}
          </div>
        </section>

      </main>

      {/* Bottom Navigation */}
      <nav
        aria-label="Primary navigation"
        className="fixed inset-x-0 bottom-0 z-30 border-t border-outline-variant bg-surface"
      >
        <div className="mx-auto grid max-w-md grid-cols-5 items-center px-2 py-2">

          <Link
            to="/"
            aria-current="page"
            className="flex flex-col items-center gap-1 text-primary"
          >
            <Icon name="home" />
            <span className="text-label-sm">Home</span>
          </Link>

          <Link
            to="/subjects"
            className="flex flex-col items-center gap-1 text-on-surface-variant transition-colors hover:text-primary"
          >
            <Icon name="school" />
            <span className="text-label-sm">Subjects</span>
          </Link>

          <Link
            to="/upload"
            aria-label="Upload notes"
            className="mx-auto flex size-12 items-center justify-center rounded-full bg-primary text-on-primary shadow-sm transition-transform duration-state-change hover:opacity-95 active:scale-95 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary"
          >
            <Icon name="add" className="size-6" />
          </Link>

          <Link
            to="/saved"
            className="flex flex-col items-center gap-1 text-on-surface-variant transition-colors hover:text-primary"
          >
            <Icon name="bookmark" />
            <span className="text-label-sm">Saved</span>
          </Link>

          <Link
            to="/profile"
            className="flex flex-col items-center gap-1 text-on-surface-variant transition-colors hover:text-primary"
          >
            <Icon name="person" />
            <span className="text-label-sm">Profile</span>
          </Link>

        </div>
      </nav>
    </div>
  );
}
