#!/bin/bash
# build-checker.sh
# Stop hook - 수정된 파일이 있는 리포에서 빌드 검증
# 편집 로그를 읽어 어떤 리포가 수정되었는지 확인 후 빌드 실행

LOG_FILE=".claude/logs/edit-log.jsonl"

if [ ! -f "$LOG_FILE" ]; then
  exit 0
fi

# 최근 편집된 파일들의 리포 추출 (최근 세션)
REPOS=$(tail -20 "$LOG_FILE" 2>/dev/null | grep -o '"repo":"[^"]*"' | sed 's/"repo":"//;s/"$//' | sort -u)

if [ -z "$REPOS" ]; then
  exit 0
fi

ERRORS_FOUND=0
ERROR_OUTPUT=""

for REPO in $REPOS; do
  # package.json이 있으면 npm/pnpm 프로젝트
  if [ -f "$REPO/package.json" ]; then
    # TypeScript 빌드 체크
    if [ -f "$REPO/tsconfig.json" ]; then
      BUILD_OUTPUT=$(cd "$REPO" && npx tsc --noEmit 2>&1)
      BUILD_EXIT=$?
      if [ $BUILD_EXIT -ne 0 ]; then
        ERROR_COUNT=$(echo "$BUILD_OUTPUT" | grep -c "error TS")
        ERRORS_FOUND=$((ERRORS_FOUND + ERROR_COUNT))
        ERROR_OUTPUT="$ERROR_OUTPUT\n=== $REPO: $ERROR_COUNT TypeScript errors ===\n$BUILD_OUTPUT"
      fi
    fi
  fi

  # Python 프로젝트
  if [ -f "$REPO/pyproject.toml" ] || [ -f "$REPO/setup.py" ]; then
    if command -v python3 &>/dev/null; then
      PY_OUTPUT=$(cd "$REPO" && python3 -m py_compile *.py 2>&1)
      if [ $? -ne 0 ]; then
        ERRORS_FOUND=$((ERRORS_FOUND + 1))
        ERROR_OUTPUT="$ERROR_OUTPUT\n=== $REPO: Python compile errors ===\n$PY_OUTPUT"
      fi
    fi
  fi

  # Go 프로젝트
  if [ -f "$REPO/go.mod" ]; then
    GO_OUTPUT=$(cd "$REPO" && go build ./... 2>&1)
    if [ $? -ne 0 ]; then
      ERROR_COUNT=$(echo "$GO_OUTPUT" | grep -c "^.*\.go:")
      ERRORS_FOUND=$((ERRORS_FOUND + ERROR_COUNT))
      ERROR_OUTPUT="$ERROR_OUTPUT\n=== $REPO: $ERROR_COUNT Go build errors ===\n$GO_OUTPUT"
    fi
  fi
done

# 결과 출력
if [ $ERRORS_FOUND -gt 0 ]; then
  echo ""
  echo "========================================"
  echo "  BUILD CHECK: $ERRORS_FOUND error(s) found"
  echo "========================================"
  echo -e "$ERROR_OUTPUT"
  echo ""
  if [ $ERRORS_FOUND -ge 5 ]; then
    echo "  Recommend: launch build-error-resolver agent"
  else
    echo "  Please fix these errors before proceeding."
  fi
  echo "========================================"
fi

# 편집 로그 초기화 (세션 단위)
> "$LOG_FILE"
