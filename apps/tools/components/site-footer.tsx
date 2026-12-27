"use client";

import Link from "next/link";
import { FooterShareLink } from "@wiserfiles/ui";

// Marketing footer for the PDF tools app.
export default function SiteFooter() {
  return (
    <footer className="glass-3d mt-8">
      <div className="mx-auto grid w-full max-w-7xl gap-8 px-6 py-10 md:grid-cols-4 md:px-10">
        <div className="space-y-3">
          <p className="font-display text-2xl font-semibold tracking-tight text-slate-950">
            WiserFiles
          </p>
          <p className="text-sm text-slate-600">
            by <Link href="/about" className="font-semibold text-slate-800 underline decoration-slate-300 hover:decoration-slate-600">Ideal Software Solutions</Link>
          </p>
          <p className="max-w-sm text-sm text-slate-600">
            Every PDF tool you need, free.
          </p>
        </div>

        <div>
          <p className="type-eyebrow text-slate-500">Core Tools</p>
          <div className="mt-3 flex flex-col gap-2 text-sm text-slate-700">
            <Link href="/tools/merge-pdf" className="footer-link">Merge PDF</Link>
            <Link href="/tools/split-pdf" className="footer-link">Split PDF</Link>
            <Link href="/tools/compress-pdf" className="footer-link">Compress PDF</Link>
            <Link href="/tools/pdf-to-word" className="footer-link">PDF to Word</Link>
            <Link href="/tools/sign-pdf" className="footer-link">Sign PDF</Link>
          </div>
        </div>

        <div>
          <p className="type-eyebrow text-slate-500">Product</p>
          <div className="mt-3 flex flex-col gap-2 text-sm text-slate-700">
            <Link href="/docs" className="footer-link">Docs</Link>
            <FooterShareLink />
          </div>
        </div>

        <div>
          <p className="type-eyebrow text-slate-500">Company</p>
          <div className="mt-3 flex flex-col gap-2 text-sm text-slate-700">
            <Link href="/about" className="footer-link">About</Link>
            <Link href="/faq" className="footer-link">FAQ</Link>
            <Link href="/privacy" className="footer-link">Privacy</Link>
            <Link href="/terms" className="footer-link">Terms</Link>
          </div>
        </div>
      </div>
    </footer>
  );
}
