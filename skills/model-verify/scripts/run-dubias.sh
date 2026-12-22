#!/usr/bin/env bash
# macOS / Linux helper for running Ikaleio/dubias (lmfpd) safely
set -euo pipefail

MODE="codex"
MODEL=""
EFFORT="low"
ROUNDS="1"
TOKENIZER=""
BASE_URL=""
API_KEY=""
API_TYPE="responses"
CODEX_PATH=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode) MODE="$2"; shift 2 ;;
    --model|-m) MODEL="$2"; shift 2 ;;
    --effort|-e) EFFORT="$2"; shift 2 ;;
    --rounds|-n) ROUNDS="$2"; shift 2 ;;
    --tokenizer) TOKENIZER="--tokenizer"; shift ;;
    --base-url|-b) BASE_URL="$2"; shift 2 ;;
    --api-key|-k) API_KEY="$2"; shift 2 ;;
    --api|-a) API_TYPE="$2"; shift 2 ;;
    --codex-path) CODEX_PATH="$2"; shift 2 ;;
    *) echo "Unknown arg: $1" >&2; exit 1 ;;
  esac
done

ARGS=(--yes lmfpd@latest)

if [[ "$MODE" == "codex" ]]; then
  if [[ -z "$CODEX_PATH" ]]; then
    CODEX_PATH="$(command -v codex || true)"
  fi
  if [[ -z "$MODEL" && -f "$HOME/.codex/config.toml" ]]; then
    MODEL="$(grep -E '^\s*model\s*=' "$HOME/.codex/config.toml" | head -n1 | sed -E 's/.*"([^"]+)".*/\1/' || true)"
  fi
  if [[ -z "$MODEL" ]]; then
    echo "Error: --model is required (could not read default from ~/.codex/config.toml)" >&2
    exit 1
  fi
  if [[ -n "$CODEX_PATH" ]]; then
    ARGS+=(--codex-cli-path "$CODEX_PATH")
  else
    ARGS+=(--codex-cli)
  fi
  ARGS+=(-m "$MODEL")
  [[ -n "$EFFORT" ]] && ARGS+=(-e "$EFFORT")
else
  if [[ -z "$BASE_URL" || -z "$API_KEY" || -z "$MODEL" ]]; then
    echo "Error: API mode requires --base-url, --api-key, and --model" >&2
    exit 1
  fi
  ARGS+=(-b "$BASE_URL" -k "$API_KEY" -m "$MODEL" -a "$API_TYPE")
  [[ -n "$EFFORT" ]] && ARGS+=(-e "$EFFORT")
fi

[[ "$ROUNDS" -gt 1 ]] && ARGS+=(-n "$ROUNDS")
[[ -n "$TOKENIZER" ]] && ARGS+=("$TOKENIZER")
ARGS+=(--json)

exec npx "${ARGS[@]}"
