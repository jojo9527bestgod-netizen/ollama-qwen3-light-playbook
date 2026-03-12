#!/usr/bin/env bash
set -euo pipefail
if [ $# -lt 1 ]; then
  echo "Usage: $0 \"你的提示词\"" >&2
  exit 1
fi
PROMPT="$* /no_think"
ollama run qwen3-light-helper "$PROMPT"
