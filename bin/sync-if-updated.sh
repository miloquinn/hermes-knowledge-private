#!/usr/bin/env bash
set -euo pipefail

REPO="${HERMES_KNOWLEDGE_REPO:-$HOME/HermesKnowledge}"
BRANCH="${HERMES_KNOWLEDGE_BRANCH:-main}"
LOG_DIR="$HOME/Library/Logs/HermesKnowledge"
LOG_FILE="$LOG_DIR/sync.log"
LOCK_DIR="${TMPDIR:-/tmp}/hermes-knowledge-sync.lock"

mkdir -p "$LOG_DIR"
log() { printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S %Z')" "$*" >> "$LOG_FILE"; }

if ! mkdir "$LOCK_DIR" 2>/dev/null; then
  log "another sync is running; skip"
  exit 0
fi
trap 'rmdir "$LOCK_DIR" 2>/dev/null || true' EXIT

if [ ! -d "$REPO/.git" ]; then
  log "repo missing or not a git repo: $REPO"
  exit 0
fi

cd "$REPO"

# Do not auto-pull over local edits; this avoids conflict surprises.
if ! git diff --quiet || ! git diff --cached --quiet; then
  log "local changes exist; skip pull"
  exit 0
fi

if ! git fetch origin "$BRANCH" --quiet; then
  log "fetch failed"
  exit 0
fi

LOCAL="$(git rev-parse HEAD)"
REMOTE="$(git rev-parse "origin/$BRANCH")"

if [ "$LOCAL" != "$REMOTE" ]; then
  log "remote updated: $LOCAL -> $REMOTE; pulling"
  if git pull --rebase --autostash origin "$BRANCH" >> "$LOG_FILE" 2>&1; then
    log "pull ok: $(git rev-parse --short HEAD)"
  else
    log "pull failed"
    exit 1
  fi
else
  log "already up to date: $(git rev-parse --short HEAD)"
fi
