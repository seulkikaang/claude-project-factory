---
name: project-orchestrator
description: 사용자의 요청에 맞는 Claude Code 프로젝트를 최상의 퀄리티로 구성해주는 핵심 스킬. 'new project', '프로젝트 만들어', 'set up a project', '프로젝트 구성', 'scaffold', '초기 설정', 'boilerplate', '스캐폴딩', '프로젝트 셋업' 등의 요청 시 사용. 기술 스택 결정, 글로벌 스킬/에이전트 매핑, 훅 구성, CLAUDE.md 생성을 자동으로 수행한다.
---

# Project Orchestrator

사용자의 요청을 분석하여 최적의 Claude Code 프로젝트를 구성하는 오케스트레이터.

## 핵심 워크플로우

### Phase 1: 요구사항 분석

사용자 요청에서 다음을 추출한다:

1. 프로젝트 목적 - 무엇을 만들려는가
2. 기술 스택 - 명시된 기술 또는 추론 가능한 기술
3. 규모 - 소규모 스크립트인지, 대규모 앱인지
4. 특수 요구사항 - 보안, 성능, 접근성, 국제화 등

불명확한 경우 /clarify 플러그인을 활용하거나 직접 질문한다.
절대 추측으로 진행하지 않는다.

### Phase 2: 기술 스택 결정

사용자가 명시하지 않은 경우, 프로젝트 유형별 권장 스택을 제안한다:

- 웹 프론트엔드: React 19 + TypeScript + TanStack Query/Router + Tailwind CSS
- 웹 백엔드 (Node): Express/Fastify + TypeScript + Prisma + PostgreSQL
- 웹 백엔드 (Python): FastAPI + SQLAlchemy + PostgreSQL
- 웹 백엔드 (Go): standard library / chi + PostgreSQL
- 웹 백엔드 (Java): Spring Boot 3 + JPA + PostgreSQL
- 모바일: React Native 또는 Flutter (사용자 선호에 따라)
- CLI: 언어 선택 후 적절한 프레임워크
- AI/ML: Python + PyTorch/TensorFlow + FastAPI

### Phase 3: 글로벌 자산 매핑

기술 스택이 결정되면 글로벌 설치된 자산에서 끌어올 목록을 작성한다.

#### 스킬 매핑 테이블

| 기술 | 필수 스킬 | 선택 스킬 |
|------|----------|----------|
| TypeScript/React | frontend-patterns, coding-standards | frontend-design, e2e-testing |
| TypeScript/Node | backend-patterns, api-design, coding-standards | security-review |
| Python | python-patterns, python-testing | django-patterns (Django인 경우) |
| Go | golang-patterns, golang-testing | - |
| Java/Spring | springboot-patterns, springboot-tdd, jpa-patterns | springboot-security, springboot-verification |
| Swift | swiftui-patterns, swift-concurrency-6-2 | swift-protocol-di-testing |
| DB | database-migrations | postgres-patterns, clickhouse-io |
| DevOps | docker-patterns, deployment-patterns | using-git-worktrees |
| 모든 프로젝트 | coding-standards, verification-loop | tdd-workflow, systematic-debugging |

#### 에이전트 매핑 테이블

| 역할 | 에이전트 | 소환 조건 |
|------|---------|----------|
| 아키텍처 설계 | architect | 새 프로젝트 계획 시 |
| 프론트엔드 | engineering-frontend-developer | React/Vue/Svelte 작업 |
| 백엔드 | engineering-backend-architect | API/서버 설계 |
| 보안 | engineering-security-engineer | 인증, 권한, 보안 감사 |
| 테스트 | testing-api-tester, testing-performance-benchmarker | API 검증, 성능 테스트 |
| 접근성 | testing-accessibility-auditor | UI 접근성 검증 |
| 문서 | engineering-technical-writer | README, API 문서 |
| 코드 리뷰 | code-reviewer | PR 전 품질 검증 |
| 빌드 에러 | build-error-resolver | 빌드 실패 시 |
| 디자인 | design-ui-designer | 디자인 시스템 |
| UX | design-ux-architect | 정보 아키텍처 |
| DevOps | engineering-devops-automator | CI/CD 구성 |
| AI/ML | engineering-ai-engineer | ML 모델 구축 |
| 프로토타입 | engineering-rapid-prototyper | MVP 빠른 구현 |

#### 명령어 매핑

| 워크플로우 | 명령어 시퀀스 |
|-----------|-------------|
| 새 기능 개발 | /brainstorm -> /plan -> /tdd -> /implement |
| 버그 수정 | /debug -> /build-fix |
| 코드 품질 | /quality-gate --fix -> /code-review -> /verify full |
| 문서화 | /update-docs -> /update-codemaps |
| 세션 마무리 | /wrap -> /learn |

### Phase 4: 부족한 도구 탐색

매핑 테이블에 없는 기술이나 특수 요구사항이 있으면:

1. find-skill 스킬로 웹 검색:
   ```bash
   npx skills find [기술명]
   ```

2. 검색 결과가 있으면 설치 제안:
   ```bash
   npx skills add [owner/repo@skill] -g -y
   ```

3. 검색 결과가 없으면 skill-creator로 새 스킬 생성:
   - /skill-create 명령어 또는 skill-creator 스킬 활용
   - SKILL.md 작성 -> 테스트 -> 프로젝트에 포함

### Phase 5: 프로젝트 스캐폴딩

다음 파일들을 생성한다:

#### 1. CLAUDE.md (프로젝트 루트)
- 프로젝트 개요 (100줄 이내)
- 빠른 명령어
- 프로젝트 특화 설정
- dev docs 시스템 지침
- Output 규칙 (큰 따옴표/작은 따옴표, 짝대기 규칙)

#### 2. .claude/settings.json
- 프로젝트별 훅 설정
- 권한 설정
- 환경 변수

#### 3. .claude/skills/ (프로젝트 전용 스킬)
- 프로젝트 도메인 스킬 (필요시)
- output-rules 스킬 (필수)

#### 4. .claude/commands/ (슬래시 명령어)
- /dev-docs - 개발 문서 생성
- /dev-docs-update - 개발 문서 갱신
- 프로젝트별 추가 명령어

#### 5. .claude/scripts/ (유틸리티)
- skill-activator.sh - 스킬 자동 활성화
- build-checker.sh - 빌드 검증
- edit-tracker.sh - 편집 추적

### Phase 6: 품질 검증

생성된 프로젝트를 점검한다:

- [ ] CLAUDE.md가 200줄 이내인가
- [ ] Output 규칙이 포함되어 있는가
- [ ] 훅이 올바르게 설정되어 있는가
- [ ] 필수 스킬이 모두 매핑되어 있는가
- [ ] dev docs 시스템이 설정되어 있는가
- [ ] 슬래시 명령어가 등록되어 있는가

## 스킬 자동 활성화 규칙

settings.json의 훅이 다음 패턴을 감지하여 스킬을 활성화한다:

### 키워드 기반
- 'frontend', 'component', 'UI', 'CSS', 'style' -> frontend-patterns
- 'backend', 'API', 'route', 'controller', 'service' -> backend-patterns
- 'test', 'TDD', 'spec', 'coverage' -> tdd-workflow
- 'deploy', 'CI/CD', 'Docker', 'k8s' -> deployment-patterns
- 'database', 'migration', 'schema', 'query' -> database-migrations
- 'security', 'auth', 'permission', 'CORS' -> security-review

### 파일 경로 기반
- src/components/**, pages/**, app/** -> frontend-patterns
- src/api/**, routes/**, controllers/** -> backend-patterns
- **/*.test.*, **/*.spec.* -> tdd-workflow
- Dockerfile, docker-compose.* -> docker-patterns
- prisma/**, migrations/** -> database-migrations

## 프로젝트 템플릿

### 최소 프로젝트 구조
```
project-name/
  CLAUDE.md
  .claude/
    settings.json
    settings.local.json
    skills/
      output-rules/
        SKILL.md
    commands/
      dev-docs.md
      dev-docs-update.md
  dev/
    active/
```

### 전체 프로젝트 구조 (대규모)
```
project-name/
  CLAUDE.md
  .claude/
    settings.json
    settings.local.json
    skills/
      output-rules/
        SKILL.md
      [domain-skill]/
        SKILL.md
        references/
    commands/
      dev-docs.md
      dev-docs-update.md
      code-review.md
      setup-hooks.md
    scripts/
      skill-activator.sh
      build-checker.sh
      edit-tracker.sh
  dev/
    active/
  docs/
    ARCHITECTURE.md
    TROUBLESHOOTING.md
```
