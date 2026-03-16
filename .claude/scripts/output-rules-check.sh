#!/bin/bash
# output-rules-check.sh
# 수정된 파일에서 Output 규칙 위반을 검사하는 스크립트
# PostToolUse 또는 Stop 훅에서 사용

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | grep -o '"file_path":"[^"]*"' | head -1 | sed 's/"file_path":"//;s/"$//' 2>/dev/null)
if [ -z "$FILE_PATH" ]; then
  FILE_PATH=$(echo "$INPUT" | grep -o '"path":"[^"]*"' | head -1 | sed 's/"path":"//;s/"$//' 2>/dev/null)
fi

if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

# 코드 파일은 제외 (문서/마크다운/텍스트만 검사)
EXT="${FILE_PATH##*.}"
case "$EXT" in
  md|txt|rst|adoc)
    ;;
  *)
    exit 0
    ;;
esac

VIOLATIONS=""

# em dash 검사 (Unicode U+2014, U+2013, 또는 -- / ---)
if grep -Pn '[\x{2014}\x{2013}]|---|--' "$FILE_PATH" 2>/dev/null | head -5 | grep -q .; then
  VIOLATIONS="$VIOLATIONS\n  - em dash or -- detected (use single hyphen '-' instead)"
fi

if [ -n "$VIOLATIONS" ]; then
  echo ""
  echo "========================================"
  echo "  OUTPUT RULES CHECK: $FILE_PATH"
  echo "========================================" 
  echo -e "  Violations found:$VIOLATIONS"
  echo ""
  echo "  Reminder:"
  echo "    - Dialogue quotes only: use double quotes"
  echo "    - General references: use single quotes"
  echo "    - Use hyphen '-' not em dash"
  echo "========================================"
fi
