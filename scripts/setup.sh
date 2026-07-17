#!/bin/bash
set -e

# Setup script for a fresh Replit import or after exporting the project.
# Runs all one-time steps that are needed before the app can serve requests.
# It is idempotent: running it again on an already-set-up project is safe.

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "==> Installing dependencies (pnpm)..."
pnpm install --frozen-lockfile

echo "==> Building shared library TypeScript declarations..."
pnpm run typecheck:libs

echo "==> Running database migrations..."
if [ -z "${DATABASE_URL:-}" ]; then
  echo "ERROR: DATABASE_URL is not set. Cannot run migrations."
  exit 1
fi
pnpm --filter @workspace/db run db:migrate

echo "==> Setup complete."
echo "Restart the 'API Server' and 'PlaySyncer Frontend' workflows to use the fresh build."
