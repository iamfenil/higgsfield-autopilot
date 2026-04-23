#!/bin/bash
cd "/Volumes/Indiibot/higgsfield-autopilot"

echo "🌐 Launching Chrome with remote debugging on port 9222..."
/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome \
  --remote-debugging-port=9222 \
  --user-data-dir="$HOME/Library/Application Support/Google/Chrome" \
  https://higgsfield.ai &

echo "⏳ Waiting for Chrome to start..."
sleep 3

echo "🚀 Starting Claude Code (Higgsfield Autopilot)..."
echo "⚠️  Log in to Higgsfield in the Chrome window, then tell Claude what to create."
echo ""
claude --dangerously-skip-permissions
