#!/usr/bin/env sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

cleanup() {
  if [ -n "${BACK_PID:-}" ] && kill -0 "$BACK_PID" 2>/dev/null; then
    kill "$BACK_PID" 2>/dev/null || true
  fi
  if [ -n "${FRONT_PID:-}" ] && kill -0 "$FRONT_PID" 2>/dev/null; then
    kill "$FRONT_PID" 2>/dev/null || true
  fi
}

trap cleanup INT TERM EXIT

echo "Demarrage backend..."
(
  cd "$ROOT_DIR/backend"
  uv run uvicorn main:app --reload
) &
BACK_PID=$!

echo "Demarrage frontend..."
(
  cd "$ROOT_DIR/frontend"
  npm run dev
) &
FRONT_PID=$!

echo "Backend PID: $BACK_PID"
echo "Frontend PID: $FRONT_PID"
echo "App frontend: http://localhost:5173"
echo "API backend:   http://localhost:8000/docs"

wait "$BACK_PID" "$FRONT_PID"
