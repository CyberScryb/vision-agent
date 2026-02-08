#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install PDM if not already available
if ! command -v pdm &> /dev/null; then
  pip install pdm
fi

# Install all dependencies (including dev group) using PDM
cd "$CLAUDE_PROJECT_DIR"
pdm install --dev
