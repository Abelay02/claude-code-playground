#!/bin/bash
set -euo pipefail

# Only run in remote/web environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install Node.js dependencies
if [ -f "package.json" ]; then
  echo "Installing Node.js dependencies..."
  npm install
fi

# Install and start sequential-thinking MCP server (SSE mode)
echo "Setting up sequential-thinking MCP server..."
pip install --quiet --ignore-installed cryptography cffi 2>/dev/null || true
pip install --quiet sequential-thinking-mcp 2>/dev/null || true

# Start the MCP server in the background
echo "Starting sequential-thinking MCP server on port 8000..."
nohup sequential-thinking-mcp --mode sse --host 127.0.0.1 --port 8000 > /tmp/sequential-thinking.log 2>&1 &

# Wait for server to be ready
for i in {1..10}; do
  if curl -s http://127.0.0.1:8000/sse > /dev/null 2>&1; then
    echo "Sequential-thinking MCP server is ready!"
    break
  fi
  sleep 1
done

echo "Session startup complete!"
