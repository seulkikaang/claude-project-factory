# Project Factory - 최상의 퀄리티 Claude Code 프로젝트 생성기

이 프로젝트는 사용자의 요청에 맞는 Claude Code 프로젝트를 최고 퀄리티로 구성해주는 메타-프로젝트이다.

## 핵심 원칙

- 모든 프로젝트는 'plan first, build second' 원칙을 따른다
- 글로벌 설치된 스킬/에이전트/플러그인/명령어를 최대한 활용한다
- 부족한 스킬은 find-skill로 검색하거나 skill-creator로 새로 만든다
- dev docs 시스템으로 컨텍스트 유실을 방지한다

## Output 규칙 (커스터마이즈 가능)

아래는 기본 예시이며, 프로젝트에 맞게 `.claude/skills/output-rules/SKILL.md`에서 수정 가능:

1. 대화 인용만 ""(큰 따옴표), 일반 인용은 ''(작은 따옴표)
2. 긴 짝대기(em dash) 대신 작은 짝대기 '-' 사용

## 빠른 명령어

| 명령어 | 설명 |
|--------|------|
| `/new-project` | 새 프로젝트 생성 마법사 시작 |
| `/setup-hooks` | 현재 프로젝트에 맞는 훅 자동 구성 |
| `/find-tools` | 프로젝트에 필요한 스킬/에이전트 탐색 |
| `/dev-docs` | 개발 문서 시스템 초기화 |
| `/project-review` | 프로젝트 설정 품질 검토 |

## 글로벌 자산 경로

```
~/.claude/
  plugins/    - 플러그인
  agents/     - 에이전트
  skills/     - 스킬
  commands/   - 명령어
  rules/      - 언어별 규칙 (common, golang, python, swift, typescript)
```

> 각 디렉토리의 자산 수는 사용자 환경마다 다르다. `/find-tools`로 필요한 도구를 탐색하고 설치할 수 있다.

## 프로젝트 생성 워크플로우

1. 요구사항 분석 - /clarify 또는 직접 분석
2. 프로젝트 유형 판별 - 웹앱, API, 모바일, CLI, 라이브러리 등
3. 기술 스택 결정 - 언어, 프레임워크, DB, 인프라
4. 글로벌 자산 매핑 - 어떤 스킬/에이전트/명령어를 끌어올지 결정
5. 부족한 도구 탐색 - find-skill로 검색 또는 skill-creator로 생성
6. 프로젝트 스캐폴딩 - CLAUDE.md, settings.json, 훅, 스킬, 명령어 생성
7. 품질 검증 - /project-review로 최종 점검

## Dev Docs 시스템

대규모 작업 시작 시 반드시:

```
mkdir -p dev/active/[task-name]/
```

세 개의 문서를 생성한다:
- `[task-name]-plan.md` - 승인된 계획
- `[task-name]-context.md` - 핵심 파일, 결정사항
- `[task-name]-tasks.md` - 작업 체크리스트

작업 계속 시:
- `/dev/active/` 확인
- 세 파일 모두 읽은 후 진행
- 'Last Updated' 타임스탬프 갱신

## 프로젝트 유형별 기본 매핑

### 웹 프론트엔드 (React/Vue/Svelte)
- 스킬: frontend-patterns, frontend-design, e2e-testing, coding-standards
- 에이전트: engineering-frontend-developer, design-ui-designer, testing-accessibility-auditor
- 명령어: /tdd, /code-review, /verify, /e2e

### 웹 백엔드 (Node/Python/Go/Java)
- 스킬: backend-patterns, api-design, security-review, database-migrations
- 에이전트: engineering-backend-architect, engineering-security-engineer, testing-api-tester
- 명령어: /tdd, /code-review, /build-fix, /debug

### 풀스택 웹앱
- 위 프론트엔드 + 백엔드 모두 포함
- 추가 스킬: docker-patterns, deployment-patterns
- 추가 에이전트: engineering-devops-automator

### 모바일 앱 (iOS/Android)
- 스킬: swiftui-patterns 또는 적절한 모바일 스킬
- 에이전트: engineering-mobile-app-builder
- find-skill로 추가 탐색: `npx skills find react-native` 또는 `npx skills find flutter`

### Python 데이터/AI
- 스킬: python-patterns, python-testing
- 에이전트: engineering-ai-engineer, engineering-data-engineer
- 명령어: /python-review, /tdd

### CLI 도구
- 스킬: coding-standards, verification-loop
- 에이전트: engineering-rapid-prototyper
- 명령어: /tdd, /code-review

### DevOps/인프라
- 스킬: docker-patterns, deployment-patterns, using-git-worktrees
- 에이전트: engineering-devops-automator, support-infrastructure-maintainer
- 명령어: /verify, /build-fix

## 훅 설정 가이드

모든 프로젝트에 공통 적용되는 훅:

### UserPromptSubmit - 스킬 자동 활성화
프롬프트 분석 후 관련 스킬을 컨텍스트에 주입

### Stop - 빌드 검증
응답 완료 후 수정된 파일의 리포에서 빌드 실행, 에러 검출

### Stop - 에러 핸들링 리마인더
수정된 파일에서 위험 패턴 감지 시 자가 점검 알림

### PostToolUse - 파일 편집 추적
편집된 파일과 소속 리포 로깅

## 참고 문서

- .claude/skills/project-orchestrator/SKILL.md - 프로젝트 구성 핵심 로직
- .claude/skills/output-rules/SKILL.md - Output 규칙 강제
- .claude/skills/smart-skill-finder/SKILL.md - 스킬 탐색 및 생성 가이드
- .claude/scripts/ - 유틸리티 스크립트
