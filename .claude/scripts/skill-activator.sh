#!/bin/bash
# skill-activator.sh
# UserPromptSubmit hook - 프롬프트 분석 후 관련 스킬 활성화 알림
# stdin으로 JSON 입력받아 키워드 매칭

INPUT=$(cat)
PROMPT=$(echo "$INPUT" | grep -o '"content":"[^"]*"' | head -1 | sed 's/"content":"//;s/"$//' 2>/dev/null || echo "")

SKILLS=""

# 프론트엔드 키워드
if echo "$PROMPT" | grep -qiE '(frontend|component|react|vue|svelte|CSS|style|UI|tailwind|layout|responsive)'; then
  SKILLS="$SKILLS frontend-patterns frontend-design"
fi

# 백엔드 키워드
if echo "$PROMPT" | grep -qiE '(backend|API|route|controller|service|endpoint|server|middleware|REST)'; then
  SKILLS="$SKILLS backend-patterns api-design"
fi

# 테스트 키워드
if echo "$PROMPT" | grep -qiE '(test|TDD|spec|coverage|jest|vitest|playwright|cypress|pytest)'; then
  SKILLS="$SKILLS tdd-workflow e2e-testing"
fi

# 데이터베이스 키워드
if echo "$PROMPT" | grep -qiE '(database|DB|migration|schema|query|SQL|prisma|sequelize|typeorm|JPA)'; then
  SKILLS="$SKILLS database-migrations postgres-patterns"
fi

# 보안 키워드
if echo "$PROMPT" | grep -qiE '(security|auth|permission|CORS|CSRF|XSS|injection|token|JWT|OAuth)'; then
  SKILLS="$SKILLS security-review"
fi

# DevOps 키워드
if echo "$PROMPT" | grep -qiE '(deploy|Docker|CI/CD|kubernetes|k8s|container|nginx|PM2)'; then
  SKILLS="$SKILLS docker-patterns deployment-patterns"
fi

# Python 키워드
if echo "$PROMPT" | grep -qiE '(python|django|fastapi|flask|pytest|pip|poetry|uvicorn)'; then
  SKILLS="$SKILLS python-patterns python-testing"
fi

# Go 키워드
if echo "$PROMPT" | grep -qiE '(golang|go mod|goroutine|chi|gin|fiber)'; then
  SKILLS="$SKILLS golang-patterns golang-testing"
fi

# Java/Spring 키워드
if echo "$PROMPT" | grep -qiE '(java|spring|springboot|JPA|hibernate|maven|gradle|junit)'; then
  SKILLS="$SKILLS springboot-patterns springboot-tdd jpa-patterns"
fi

# Swift 키워드
if echo "$PROMPT" | grep -qiE '(swift|swiftui|iOS|visionOS|xcode|actor|concurrency)'; then
  SKILLS="$SKILLS swiftui-patterns swift-concurrency-6-2"
fi

# 문서 키워드
if echo "$PROMPT" | grep -qiE '(document|README|docs|architecture|diagram)'; then
  SKILLS="$SKILLS article-writing"
fi

# 디버깅 키워드
if echo "$PROMPT" | grep -qiE '(debug|error|bug|crash|fix|issue|problem|broken)'; then
  SKILLS="$SKILLS systematic-debugging"
fi

# 프로젝트 생성 키워드
if echo "$PROMPT" | grep -qiE '(new project|프로젝트 만들|scaffold|boilerplate|setup|초기 설정|셋업|스캐폴딩)'; then
  SKILLS="$SKILLS project-orchestrator smart-skill-finder"
fi

# 결과 출력
if [ -n "$SKILLS" ]; then
  UNIQUE_SKILLS=$(echo "$SKILLS" | tr ' ' '\n' | sort -u | tr '\n' ' ')
  echo ""
  echo "========================================"
  echo "  SKILL ACTIVATION CHECK"
  echo "========================================"
  echo ""
  echo "  Recommended skills for this prompt:"
  for skill in $UNIQUE_SKILLS; do
    echo "    -> $skill"
  done
  echo ""
  echo "  Check these skills before proceeding."
  echo "========================================"
fi
