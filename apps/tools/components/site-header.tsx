"use client";

import Link from "next/link";
import AccountControls from "./account-controls";
import { ThemeToggle } from "@wiserfiles/ui";

// The global site header for the PDF tools app.
export default function SiteHeader() {
  return (
    <header className="sticky top-0 z-50 border-b border-[var(--border)] bg-[var(--surface)]">
      <div className="mx-auto flex h-16 w-full max-w-[1440px] items-center justify-between gap-4 px-4 md:px-8">
        <div className="flex min-w-0 items-center gap-4 md:gap-8">
          {/* Spacer for the mobile tool-nav hamburger (fixed, top-left). */}
          <div className="w-11 shrink-0 md:hidden" aria-hidden="true" />

          <Link href="/" className="flex shrink-0 items-center gap-2.5">
            <span className="inline-flex h-9 w-9 items-center justify-center rounded-lg bg-[var(--accent-600)] text-sm font-bold text-white ring-1 ring-black/5">
              WF
            </span>
            <span className="font-display text-lg font-semibold tracking-tight text-[var(--headline)]">
              WiserFiles
            </span>
          </Link>

          <nav className="hidden items-center gap-1 md:flex" aria-label="Primary">
            <Link href="/#tools" className="nav-link">Tools</Link>
            <Link href="/docs" className="nav-link">Docs</Link>
          </nav>
        </div>

        <div className="flex shrink-0 items-center gap-2">
          <ThemeToggle />
          <AccountControls />
        </div>
      </div>
    </header>
  );
}
