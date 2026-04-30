#!/bin/bash
cd "/Volumes/Indiibot/higgsfield-autopilot"

echo "🚀 Starting Higgsfield Autopilot..."
echo ""
echo "📌 First time? Authenticate the Higgsfield MCP:"
echo "   Claude Settings → Connectors → Add → https://mcp.higgsfield.ai/mcp"
echo ""
echo "✅ Once authenticated, just tell Claude what to create."
echo ""
claude --dangerously-skip-permissions
