# WiserFiles — PDF Tools

The PDF tools app (iLovePDF-style directory + workbench). Formerly `apps/tools`
of the `pdf-saas` monorepo; now its own repository.

```
pdf-tools/
├── apps/
│   └── tools/       # PDF tools directory + workbench (Next.js 16 App Router)
├── packages/
│   ├── shared/      # @wiserfiles/shared — utils, tools registry, pdf transforms
│   └── ui/          # @wiserfiles/ui — shadcn/ui (Base UI) primitives + chrome
├── scripts/         # server-side converter helpers (pdf2word, pdf2excel, ...)
├── tests/           # Playwright pixel test + structure-check corpora
└── Dockerfile       # single-app image (pnpm, no APP build arg)
```

pnpm workspaces (`apps/*`, `packages/*`). The app imports the shared packages by
name (`@wiserfiles/shared`, `@wiserfiles/ui`) through `transpilePackages`.

## Included tool functions

- Organize: Merge PDF, Split PDF, Organize PDF, Rotate PDF, Remove Pages, Extract Pages
- Optimize: Compress PDF, Repair PDF, OCR PDF, PDF to PDF-A
- Convert: PDF to Word, PDF to PowerPoint, PDF to Excel, Word to PDF, PowerPoint to PDF, Excel to PDF, PDF to JPG, JPG to PDF, HTML to PDF
- Security: Protect PDF, Unlock PDF, Redact PDF
- Edit: Watermark PDF, Page Numbers, Edit PDF, Crop PDF
- Sign: Sign PDF, Compare PDF, Scan to PDF

## Run locally

```bash
pnpm install
pnpm dev        # http://localhost:3000
```

## Quality checks

```bash
pnpm lint        # backend surface (app/api + lib, packages/src)
pnpm test        # vitest across workspaces
pnpm typecheck   # tsc --noEmit per workspace
pnpm build       # production Next.js build
```

## OCR / conversion requirements

- The OCR route (`apps/tools/app/api/ocr-pdf`) depends on OCRmyPDF plus
  `tesseract-ocr`, `ghostscript`, and `qpdf` on the server.
- PDF→Word uses `pdf2docx` (falling back to LibreOffice); PDF→Excel/PowerPoint
  use `pymupdf` + `openpyxl`/`python-pptx`. The `Dockerfile` installs these for
  the tools image.

## Docker / deploy

Single-image build:

```bash
docker build \
  --build-arg NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY=your_publishable_key \
  -t ghcr.io/your-org/wiserfiles-tools:main .
```

Or via compose:

```bash
cp env.compose.example .env
docker compose up -d --build
```

Deploy on the VPS with `./deploy.sh` (`DEPLOY_MODE=git` default; `registry`
pulls a prebuilt `TOOLS_IMAGE`). See `env.compose.example` for all variables and
`release.sh` / `ship.sh` for local build/push helpers.
