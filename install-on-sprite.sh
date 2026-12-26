#!/usr/bin/env bash
set -euo pipefail

echo "🎄 Installing SweaterBot 99 on Fly.io Sprite..."
REPO_DIR="$HOME/sweaterbot-99"

if [ -d "$REPO_DIR/.git" ]; then
  git -C "$REPO_DIR" pull --ff-only
else
  git clone https://github.com/wildanhabibie/sweaterbot-99.git "$REPO_DIR"
fi

cd "$REPO_DIR"
node --test tests/sweaterbot.test.mjs

echo "🔌 Checking Fly.io Sprites GitHub Connector..."
if command -v sprite-env >/dev/null 2>&1; then
  GW_URL=$(sprite-env connectors find github 2>/dev/null | grep -Eo 'https?://[^[:space:]]+' | head -n 1 || true)
  if [ -n "$GW_URL" ]; then
    export SPRITE_GITHUB_GATEWAY_URL="$GW_URL"
    echo "✅ Connected to Sprites GitHub Connector: $SPRITE_GITHUB_GATEWAY_URL"
  else
    echo "ℹ️  No GitHub connector attached yet (running with public fallback until attached)."
  fi
fi

echo "🚀 Starting SweaterBot 99 on port 8080..."
PORT=8080 node server.mjs
