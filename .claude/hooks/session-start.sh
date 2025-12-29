#!/bin/bash
set -euo pipefail

# Only run in remote/web environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install Node.js dependencies
# Using 'npm install' instead of 'npm ci' to take advantage of container caching
if [ -f "package.json" ]; then
  echo "Installing Node.js dependencies..."
  npm install
fi

# Install Python dependencies (uncomment if needed)
# if [ -f "requirements.txt" ]; then
#   echo "Installing Python dependencies..."
#   pip install -r requirements.txt
# fi

echo "Session startup complete!"
