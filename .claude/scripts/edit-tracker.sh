#!/bin/bash
# edit-tracker.sh
# PostToolUse hook - 편집된 파일 추적
# Write/Edit/MultiEdit 후 실행

INPUT=$(cat)
LOG_DIR=".claude/logs"
LOG_FILE="$LOG_DIR/edit-log.jsonl"

mkdir -p "$LOG_DIR"

# 파일 경로 추출 시도
FILE_PATH=$(echo "$INPUT" | grep -o '"file_path":"[^"]*"' | head -1 | sed 's/"file_path":"//;s/"$//' 2>/dev/null)
if [ -z "$FILE_PATH" ]; then
  FILE_PATH=$(echo "$INPUT" | grep -o '"path":"[^"]*"' | head -1 | sed 's/"path":"//;s/"$//' 2>/dev/null)
fi

TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
TOOL_NAME=$(echo "$INPUT" | grep -o '"tool_name":"[^"]*"' | head -1 | sed 's/"tool_name":"//;s/"$//' 2>/dev/null)

if [ -n "$FILE_PATH" ]; then
  # 어느 디렉토리에 속하는지 판별
  REPO_DIR=$(echo "$FILE_PATH" | cut -d'/' -f1-2)

  echo "{\"timestamp\":\"$TIMESTAMP\",\"tool\":\"$TOOL_NAME\",\"file\":\"$FILE_PATH\",\"repo\":\"$REPO_DIR\"}" >> "$LOG_FILE"
fi
