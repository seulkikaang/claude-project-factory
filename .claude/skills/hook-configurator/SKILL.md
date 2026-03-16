---
name: hook-configurator
description: Claude Code 훅을 프로젝트에 맞게 자동 구성하는 스킬. 'hook', '훅 설정', 'setup hooks', '자동화', 'auto format', 'auto build', 'auto check' 등의 요청 시 사용. 8가지 훅 이벤트(PreToolUse, PermissionRequest, PostToolUse, PreCompact, SessionStart, Stop, SubagentStop, UserPromptSubmit)를 프로젝트 특성에 맞게 조합한다.
---

# Hook Configurator

프로젝트 특성을 분석하여 최적의 훅 조합을 구성한다.

## 8가지 훅 이벤트

### UserPromptSubmit (프롬프트 제출 시)
- 용도: 스킬 자동 활성화, 컨텍스트 주입
- 실행 시점: Claude가 프롬프트를 처리하기 전
- stdout이 컨텍스트에 추가됨

### PreToolUse (도구 실행 전)
- 용도: 위험한 명령 차단, 파일 경로 검증, 안전한 작업 자동 승인
- matcher로 특정 도구만 필터링 가능
- exit code 2로 차단

### PermissionRequest (권한 요청 시)
- 용도: 반복적 권한 요청 자동 승인/거부
- matcher에 인수 패턴 사용 가능: 'Bash(npm test*)'

### PostToolUse (도구 실행 후)
- 용도: 편집 추적, 포맷터 실행, 린터 실행
- matcher로 Write|Edit 등 필터링

### PreCompact (컨텍스트 압축 전)
- 용도: 트랜스크립트 백업, 중요 결정 보존
- matcher: 'auto' 또는 'manual'

### SessionStart (세션 시작 시)
- 용도: git status 주입, TODO 로드, 환경 설정
- stdout이 자동으로 컨텍스트에 추가

### Stop (Claude 응답 완료 시)
- 용도: 빌드 검증, 테스트 실행, 완료 확인
- JSON으로 'continue': true 반환하면 계속 작업

### SubagentStop (서브에이전트 완료 시)
- 용도: 서브에이전트 결과 검증, 후속 액션

## 프로젝트 유형별 권장 훅 조합

### 모든 프로젝트 (필수)

```json
{
  "UserPromptSubmit": ["skill-activator"],
  "PostToolUse (Write|Edit)": ["edit-tracker"],
  "Stop": ["output-rules-check"],
  "SessionStart": ["context-loader"]
}
```

### 웹 프론트엔드 추가

```json
{
  "Stop": ["tsc --noEmit", "output-rules-check"],
  "PermissionRequest": ["auto-approve: npm test, npm run lint"]
}
```

### 웹 백엔드 추가

```json
{
  "Stop": ["build-check", "error-handling-reminder"],
  "PermissionRequest": ["auto-approve: npm test, curl localhost"]
}
```

### Python 추가

```json
{
  "Stop": ["mypy-check", "pytest-quick"],
  "PermissionRequest": ["auto-approve: pytest, python -m"]
}
```

### 대규모 프로젝트 추가

```json
{
  "PreCompact": ["transcript-backup"],
  "SubagentStop": ["result-validator"],
  "Stop": ["build-check", "dev-docs-reminder"]
}
```

## 주의사항

- 훅 타임아웃 기본값: 60초 (빌드 체크는 30초 권장)
- 같은 이벤트에 여러 훅 등록 시 병렬 실행됨
- 동일 명령어는 자동 중복 제거됨
- 훅은 사용자 권한으로 실행됨 - 입력 검증 필수
- matcher는 대소문자 구분함 ('bash' != 'Bash')
