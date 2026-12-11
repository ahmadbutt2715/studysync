
import { useRef, useState } from "react";

const resourceTypes = [
  "Lecture Notes",
  "Past Papers",
  "Slides",
  "Study Guide",
];

const universities = [
  "NUST — Islamabad",
  "FAST-NUCES",
  "LUMS — Lahore",
  "UET Lahore",
  "COMSATS University Islamabad",
  "University of the Punjab",
  "IBA Karachi",
  "GIKI",
  "Quaid-i-Azam University",
  "NED University",
];

const departments = [
  "Computer Science",
  "Software Engineering",
  "Electrical Engineering",
  "Business Administration",
  "Mathematics",
];

const semesters = Array.from(
  { length: 8 },
  (_, index) => `Semester ${index + 1}`
);

const courses = [
  "CS-301 · Operating Systems",
  "CS-201 · Data Structures & Algorithms",
  "CS-202 · Database Systems",
  "CS-203 · Object Oriented Programming",
];

const MAX_FILE_SIZE = 10 * 1024 * 1024;

export default function UploadNote() {
  const fileInputRef = useRef(null);

  const [resourceType, setResourceType] = useState("Lecture Notes");
  const [file, setFile] = useState(null);
  const [error, setError] = useState("");
  const [submitted, setSubmitted] = useState(false);

  const [formData, setFormData] = useState({
    title: "",
    university: "",
    department: "",
    semester: "",
    course: "",
  });

  const handleChange = (event) => {
    const { name, value } = event.target;

    setFormData((previous) => ({
      ...previous,
      [name]: value,
    }));
  };

  const handleFileChange = (event) => {
    const selectedFile = event.target.files?.[0];

    if (!selectedFile) return;

    setError("");
    setSubmitted(false);

    if (selectedFile.type !== "application/pdf") {
      setError("Please select a PDF file.");
      setFile(null);
      event.target.value = "";
      return;
    }

    if (selectedFile.size > MAX_FILE_SIZE) {
      setError("File size must not exceed 10 MB.");
      setFile(null);
      event.target.value = "";
      return;
    }

    setFile(selectedFile);
  };

  const handleSubmit = (event) => {
    event.preventDefault();
    setError("");
    setSubmitted(false);

    if (!file) {
      setError("Please attach a PDF file before uploading.");
      return;
    }

    // Connect your FastAPI upload endpoint here.
    // Endpoint: POST /api/v1/notes/upload

    setSubmitted(true);
  };

  const formatFileSize = (bytes) => {
    return `${(bytes / (1024 * 1024)).toFixed(2)} MB`;
  };

  return (
    <div className="min-h-screen bg-background text-on-background font-body">

      {/* Header */}
      <header className="sticky top-0 z-20 border-b border-outline-variant bg-background">
        <div className="mx-auto flex max-w-3xl items-center gap-4 px-4 py-4">

          <button
            type="button"
            onClick={() => window.history.back()}
            aria-label="Go back"
            className="flex size-10 shrink-0 items-center justify-center rounded-full border border-outline-variant bg-surface text-on-surface transition-colors duration-state-change hover:bg-primary-container hover:text-primary"
          >
            <svg
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
              className="size-5"
            >
              <path d="m15 18-6-6 6-6" />
            </svg>
          </button>

          <div>
            <h1 className="font-display text-headline-md text-on-surface">
              Upload Notes
            </h1>
            <p className="text-label-sm text-on-surface-variant">
              Share with students across Pakistan
            </p>
          </div>

        </div>
      </header>

      {/* Main Content */}
      <main className="mx-auto max-w-3xl px-4 py-6 sm:py-8">

        {/* Success Message */}
        {submitted && (
          <div
            role="status"
            className="mb-6 flex gap-3 rounded-lg border border-success bg-success-container p-4 text-on-success-container"
          >
            <svg
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
              className="mt-0.5 size-5 shrink-0"
            >
              <path d="m5 12 4 4L19 6" />
            </svg>

            <div>
              <p className="text-title-md">
                Form validated successfully
              </p>
              <p className="mt-1 text-body-md">
                Your notes are ready to be submitted to StudySync.
              </p>
            </div>
          </div>
        )}

        <form onSubmit={handleSubmit} className="space-y-6">

          {/* Resource Type */}
          <section>
            <label className="mb-3 block text-label-lg text-on-surface">
              Resource Type
            </label>

            <div className="flex gap-2 overflow-x-auto pb-2">
              {resourceTypes.map((type) => {
                const selected = resourceType === type;

                return (
                  <button
                    key={type}
                    type="button"
                    onClick={() => setResourceType(type)}
                    aria-pressed={selected}
                    className={`shrink-0 rounded-full px-4 py-2 text-label-md transition-colors duration-state-change ${
                      selected
                        ? "bg-primary text-on-primary"
                        : "border border-outline-variant bg-surface text-on-surface hover:bg-secondary"
                    }`}
                  >
                    {type}
                  </button>
                );
              })}
            </div>
          </section>

          {/* Note Details */}
          <section className="space-y-5 rounded-lg border border-outline-variant bg-surface p-5 shadow-sm sm:p-6">

            <h2 className="font-display text-headline-md text-on-surface">
              Note Details
            </h2>

            {/* Title */}
            <div>
              <label
                htmlFor="title"
                className="mb-2 block text-label-md text-on-surface"
              >
                Note Title
              </label>

              <textarea
                id="title"
                name="title"
                rows={2}
                required
                value={formData.title}
                onChange={handleChange}
                placeholder="e.g. Trees, Graphs & Dijkstra's Algorithm"
                className="w-full resize-none rounded-md border border-outline-variant bg-surface px-3 py-2.5 text-body-md text-on-surface placeholder:text-on-surface-variant focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
              />
            </div>

            {/* University */}
            <div>
              <label
                htmlFor="university"
                className="mb-2 block text-label-md text-on-surface"
              >
                University
              </label>

              <select
                id="university"
                name="university"
                required
                value={formData.university}
                onChange={handleChange}
                className="w-full rounded-md border border-outline-variant bg-surface px-3 py-2.5 text-body-md text-on-surface focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
              >
                <option value="">Select your university</option>

                {universities.map((university) => (
                  <option key={university} value={university}>
                    {university}
                  </option>
                ))}
              </select>
            </div>

            {/* Department and Semester */}
            <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">

              <div>
                <label
                  htmlFor="department"
                  className="mb-2 block text-label-md text-on-surface"
                >
                  Department
                </label>

                <select
                  id="department"
                  name="department"
                  required
                  value={formData.department}
                  onChange={handleChange}
                  className="w-full rounded-md border border-outline-variant bg-surface px-3 py-2.5 text-body-md text-on-surface focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
                >
                  <option value="">Select department</option>

                  {departments.map((department) => (
                    <option key={department} value={department}>
                      {department}
                    </option>
                  ))}
                </select>
              </div>

              <div>
                <label
                  htmlFor="semester"
                  className="mb-2 block text-label-md text-on-surface"
                >
                  Semester
                </label>

                <select
                  id="semester"
                  name="semester"
                  required
                  value={formData.semester}
                  onChange={handleChange}
                  className="w-full rounded-md border border-outline-variant bg-surface px-3 py-2.5 text-body-md text-on-surface focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
                >
                  <option value="">Select semester</option>

                  {semesters.map((semester) => (
                    <option key={semester} value={semester}>
                      {semester}
                    </option>
                  ))}
                </select>
              </div>

            </div>

            {/* Course */}
            <div>
              <label
                htmlFor="course"
                className="mb-2 block text-label-md text-on-surface"
              >
                Course
              </label>

              <select
                id="course"
                name="course"
                required
                value={formData.course}
                onChange={handleChange}
                className="w-full rounded-md border border-outline-variant bg-surface px-3 py-2.5 text-body-md text-on-surface focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
              >
                <option value="">Select course</option>

                {courses.map((course) => (
                  <option key={course} value={course}>
                    {course}
                  </option>
                ))}
              </select>
            </div>

          </section>

          {/* Attachment */}
          <section className="space-y-4 rounded-lg border border-outline-variant bg-surface p-5 shadow-sm sm:p-6">

            <div className="flex items-center justify-between gap-3">
              <h2 className="font-display text-headline-md text-on-surface">
                Attachment
              </h2>

              <span className="font-mono text-mono-sm text-on-surface-variant">
                PDF · Max 10 MB
              </span>
            </div>

            {/* File Picker */}
            <input
              ref={fileInputRef}
              type="file"
              accept=".pdf,application/pdf"
              onChange={handleFileChange}
              className="hidden"
            />

            {!file ? (
              <button
                type="button"
                onClick={() => fileInputRef.current?.click()}
                className="flex w-full flex-col items-center justify-center rounded-md border border-dashed border-outline-variant bg-surface-container-low px-4 py-8 text-center transition-colors duration-state-change hover:border-primary hover:bg-primary-container"
              >
                <span className="mb-3 flex size-12 items-center justify-center rounded-lg bg-primary-container text-primary">
                  <svg
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="currentColor"
                    strokeWidth="1.8"
                    className="size-6"
                  >
                    <path d="M12 16V4m0 0L7 9m5-5 5 5" />
                    <path d="M4 16v3a1 1 0 0 0 1 1h14a1 1 0 0 0 1-1v-3" />
                  </svg>
                </span>

                <span className="text-title-md text-on-surface">
                  Choose a PDF file
                </span>

                <span className="mt-1 text-body-md text-on-surface-variant">
                  Select a file from your device
                </span>
              </button>
            ) : (
              <div className="flex items-center justify-between gap-3 rounded-md bg-secondary p-3">

                <div className="flex min-w-0 items-center gap-3">
                  <div className="flex size-10 shrink-0 items-center justify-center rounded-md bg-primary text-on-primary">
                    <svg
                      viewBox="0 0 24 24"
                      fill="none"
                      stroke="currentColor"
                      strokeWidth="1.8"
                      className="size-5"
                    >
                      <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z" />
                      <path d="M14 2v6h6M8 13h8M8 17h8" />
                    </svg>
                  </div>

                  <div className="min-w-0">
                    <p className="truncate text-label-lg text-on-surface">
                      {file.name}
                    </p>

                    <div className="mt-1 flex flex-wrap items-center gap-2">
                      <span className="font-mono text-mono-sm text-on-surface-variant">
                        {formatFileSize(file.size)}
                      </span>

                      <span className="rounded-full bg-success-container px-2 py-0.5 text-label-sm text-on-success-container">
                        Ready
                      </span>
                    </div>
                  </div>
                </div>

                <button
                  type="button"
                  onClick={() => fileInputRef.current?.click()}
                  className="shrink-0 text-label-md text-primary hover:underline"
                >
                  Replace
                </button>

              </div>
            )}

            {error && (
              <p role="alert" className="text-body-md text-error">
                {error}
              </p>
            )}

          </section>

          {/* Submit Button */}
          <button
            type="submit"
            className="flex w-full items-center justify-center gap-2 rounded-full bg-primary px-6 py-3.5 text-label-lg text-on-primary shadow-sm transition-colors duration-state-change hover:bg-primary-hover active:bg-primary-pressed focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary"
          >
            <svg
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
              className="size-5"
            >
              <path d="M12 16V4m0 0L7 9m5-5 5 5" />
              <path d="M4 16v3a1 1 0 0 0 1 1h14a1 1 0 0 0 1-1v-3" />
            </svg>

            Upload Notes
          </button>

        </form>
      </main>
    </div>
  );
}
