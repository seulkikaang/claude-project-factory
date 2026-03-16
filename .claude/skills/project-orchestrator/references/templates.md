# 프로젝트 템플릿 레퍼런스

프로젝트 유형별 CLAUDE.md 템플릿과 settings.json 예시.

## CLAUDE.md 템플릿

### 기본 뼈대

```markdown
# [프로젝트명]

[한 줄 설명]

## Output 규칙

1. 대화 인용만 ""(큰 따옴표), 일반 인용은 ''(작은 따옴표)
2. 긴 짝대기 대신 작은 짝대기 '-' 사용

## 빠른 명령어

| 명령어 | 설명 |
|--------|------|
| [프로젝트별 명령어] | [설명] |
| /dev-docs | 개발 문서 생성 |
| /dev-docs-update | 개발 문서 갱신 |

## 기술 스택

- [언어/프레임워크]
- [DB]
- [인프라]

## 프로젝트 구조

[간단한 트리]

## 글로벌 자산 활용

### 스킬
- [매핑된 스킬 목록]

### 에이전트
- [매핑된 에이전트 목록]

### 명령어
- [매핑된 명령어 목록]

## Dev Docs 시스템

대규모 작업 시:
1. mkdir -p dev/active/[task-name]/
2. [task-name]-plan.md, -context.md, -tasks.md 생성
3. 작업 계속 시 세 파일 확인 후 진행
4. 세션 전환 전 /dev-docs-update 실행
```

## settings.json 템플릿

### TypeScript 프로젝트

```json
{
  "hooks": {
    "UserPromptSubmit": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "bash .claude/scripts/skill-activator.sh",
            "timeout": 10000
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Write|Edit|MultiEdit",
        "hooks": [
          {
            "type": "command",
            "command": "bash .claude/scripts/edit-tracker.sh",
            "timeout": 5000
          }
        ]
      }
    ],
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "npx tsc --noEmit 2>&1 | tail -20",
            "timeout": 30000
          }
        ]
      },
      {
        "hooks": [
          {
            "type": "prompt",
            "prompt": "Output 규칙 점검: 큰 따옴표는 대화 인용에만, 작은 따옴표는 일반 인용에, em dash 대신 하이픈. 에러 핸들링 점검. 문제 있으면 수정, 없으면 확인 완료."
          }
        ]
      }
    ],
    "SessionStart": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "echo '=== Session Start ===' && date && git status --short 2>/dev/null && echo '---' && ls dev/active/ 2>/dev/null || echo 'No active tasks'"
          }
        ]
      }
    ]
  },
  "permissions": {
    "allow": [
      "Bash(npm test*)",
      "Bash(npx tsc*)",
      "Bash(npx skills*)",
      "Bash(cat *)",
      "Bash(ls *)",
      "Bash(mkdir *)"
    ],
    "deny": [
      "Bash(rm -rf /)*"
    ]
  }
}
```

### Python 프로젝트

```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "python3 -m mypy . --ignore-missing-imports 2>&1 | tail -20 || echo 'mypy not available'",
            "timeout": 30000
          }
        ]
      }
    ]
  },
  "permissions": {
    "allow": [
      "Bash(python3 -m pytest*)",
      "Bash(python3 -m mypy*)",
      "Bash(uv run*)"
    ]
  }
}
```

### Go 프로젝트

```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "go build ./... 2>&1 | tail -20 && go vet ./... 2>&1 | tail -10",
            "timeout": 30000
          }
        ]
      }
    ]
  },
  "permissions": {
    "allow": [
      "Bash(go test*)",
      "Bash(go build*)",
      "Bash(go vet*)"
    ]
  }
}
```
