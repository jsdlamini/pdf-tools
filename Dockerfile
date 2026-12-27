# syntax=docker/dockerfile:1

# Single-app Dockerfile for the PDF tools app (@wiserfiles/tools).
#   docker build -t wiserfiles-tools .

FROM node:22-bookworm-slim AS deps
WORKDIR /app
# corepack ships with Node 22 and reads `packageManager` from package.json.
RUN corepack enable
COPY package.json pnpm-workspace.yaml pnpm-lock.yaml ./
COPY apps/tools/package.json apps/tools/package.json
COPY packages/shared/package.json packages/shared/package.json
COPY packages/ui/package.json packages/ui/package.json
RUN pnpm install --frozen-lockfile

FROM node:22-bookworm-slim AS builder
WORKDIR /app
RUN corepack enable
COPY --from=deps /app/node_modules ./node_modules
COPY . .
# NEXT_PUBLIC_* vars are inlined into the client bundle at build time, so the
# Clerk publishable key MUST be present here (not just at runtime). It is a
# public key, so baking it into the image is safe; the secret key stays
# runtime-only.
ARG NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY
ARG NEXT_PUBLIC_SITE_URL
ENV NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY=$NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY
ENV NEXT_PUBLIC_SITE_URL=$NEXT_PUBLIC_SITE_URL
RUN pnpm --filter @wiserfiles/tools build

FROM node:22-bookworm-slim AS runner
WORKDIR /app
ENV NODE_ENV=production
ENV PORT=3000
ENV HOSTNAME=0.0.0.0

# Run as a non-root user. No passwordless sudo is granted. OCR/office
# conversion binaries are installed here for the pdf-to-* converter routes.
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      python3 python3-pip \
      ocrmypdf=14.0.1+dfsg1-1 tesseract-ocr=5.3.0-2 ghostscript qpdf libreoffice-writer=4:7.4.7-1+deb12u14 \
      tesseract-ocr-deu tesseract-ocr-eng tesseract-ocr-fra tesseract-ocr-spa tesseract-ocr-ita tesseract-ocr-por tesseract-ocr-nld tesseract-ocr-pol \
 && pip3 install --no-cache-dir --break-system-packages pdf2docx==0.5.13 pymupdf==1.28.2 python-docx==1.2.0 openpyxl==3.1.5 python-pptx==1.0.2 pytest==8.3.4 \
 && rm -rf /var/lib/apt/lists/* \
 && useradd --create-home --shell /bin/bash app

RUN corepack enable
COPY package.json pnpm-workspace.yaml pnpm-lock.yaml ./
COPY apps/tools/package.json apps/tools/package.json
COPY packages/shared/package.json packages/shared/package.json
COPY packages/ui/package.json packages/ui/package.json
RUN pnpm install --frozen-lockfile --prod

# Workspace package sources (the app is transpile-bundled, but keep the sources
# so runtime resolution of @wiserfiles/* never hits a dangling workspace link).
COPY packages/shared ./packages/shared
COPY packages/ui ./packages/ui

COPY --from=builder /app/apps/tools/.next ./apps/tools/.next
COPY --from=builder /app/apps/tools/public ./apps/tools/public
COPY --from=builder /app/apps/tools/next.config.ts ./apps/tools/next.config.ts
COPY scripts/pdf2word-convert.py ./scripts/pdf2word-convert.py
COPY scripts/pdf2word-structured.py ./scripts/pdf2word-structured.py
COPY scripts/pdf2excel.py ./scripts/pdf2excel.py
COPY scripts/pdf2powerpoint.py ./scripts/pdf2powerpoint.py
COPY scripts/redact-pdf.py ./scripts/redact-pdf.py
COPY scripts/log-binary-versions.sh ./scripts/log-binary-versions.sh

# Give the runtime user ownership of the app directory (Next.js writes .next/cache).
RUN chown -R app:app /app

USER app

EXPOSE 3000
CMD ["sh", "-c", "sh /app/scripts/log-binary-versions.sh && pnpm --filter @wiserfiles/tools start"]
