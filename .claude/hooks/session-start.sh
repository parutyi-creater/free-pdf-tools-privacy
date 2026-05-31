#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install html-validate for HTML linting
if [ ! -f package.json ]; then
  npm init -y --quiet
fi

npm install --save-dev html-validate
