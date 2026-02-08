#!/usr/bin/env bash
set -euo pipefail

# Read JSON input from stdin (PostToolUse hook payload)
INPUT=$(cat)

# Extract file_path and session_id
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')
SESSION_ID=$(echo "$INPUT" | jq -r '.session_id // "default"')

# No file path → exit silently
if [ -z "$FILE_PATH" ]; then
  exit 0
fi

# File doesn't exist → exit silently
if [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

# Extract lowercase extension
FILENAME=$(basename "$FILE_PATH")
if [[ "$FILENAME" == *.* ]]; then
  EXTENSION="${FILENAME##*.}"
  EXTENSION=$(echo "$EXTENSION" | tr '[:upper:]' '[:lower:]')
else
  EXTENSION=""
fi

# No extension → exit silently
if [ -z "$EXTENSION" ]; then
  exit 0
fi

# --- Load config (priority: project > user > plugin default) ---
CONFIG_FILE="${CLAUDE_PLUGIN_ROOT}/config/formatters.json"

if [ -f "${HOME}/.claude/auto-formatter.json" ]; then
  CONFIG_FILE="${HOME}/.claude/auto-formatter.json"
fi

if [ -n "${CLAUDE_PROJECT_DIR:-}" ] && [ -f "${CLAUDE_PROJECT_DIR}/.claude/auto-formatter.json" ]; then
  CONFIG_FILE="${CLAUDE_PROJECT_DIR}/.claude/auto-formatter.json"
fi

# Look up formatter command for this extension
FORMATTER_CMD=$(jq -r --arg ext "$EXTENSION" '.formatters[$ext] // empty' "$CONFIG_FILE")

# --- No formatter configured → warn (with deduplication) ---
if [ -z "$FORMATTER_CMD" ]; then
  WARNED_FILE="/tmp/auto-formatter-warned-${SESSION_ID}"

  if [ -f "$WARNED_FILE" ] && grep -qx "$EXTENSION" "$WARNED_FILE" 2>/dev/null; then
    exit 0
  fi

  echo "$EXTENSION" >> "$WARNED_FILE"

  jq -n --arg ext "$EXTENSION" --arg path "$FILE_PATH" '{
    "systemMessage": ("No formatter configured for ." + $ext + " files (e.g., " + $path + "). To add support, create .claude/auto-formatter.json with: {\"formatters\": {\"" + $ext + "\": \"your-command $FILE\"}}")
  }'
  exit 0
fi

# --- Replace $FILE placeholder with actual path ---
FORMATTER_CMD="${FORMATTER_CMD//\$FILE/$FILE_PATH}"

# --- Check if formatter binary exists ---
FORMATTER_BIN=$(echo "$FORMATTER_CMD" | awk '{print $1}')

if [[ "$FORMATTER_BIN" != "npx" && "$FORMATTER_BIN" != "bunx" && "$FORMATTER_BIN" != "pnpx" ]]; then
  if ! command -v "$FORMATTER_BIN" &>/dev/null; then
    jq -n --arg bin "$FORMATTER_BIN" --arg ext "$EXTENSION" '{
      "systemMessage": ("Formatter \"" + $bin + "\" for ." + $ext + " files is not installed. Install it or update .claude/auto-formatter.json.")
    }'
    exit 0
  fi
fi

# --- Run formatter ---
if eval "$FORMATTER_CMD" >/dev/null 2>&1; then
  exit 0
else
  jq -n --arg ext "$EXTENSION" --arg cmd "$FORMATTER_CMD" '{
    "systemMessage": ("Formatter failed for ." + $ext + " file: " + $cmd)
  }'
  exit 0
fi
