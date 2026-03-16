# 글로벌 자산 카탈로그

프로젝트 구성 시 참조하는 글로벌 설치 자산의 예시 목록.
사용자 환경에 따라 설치된 자산이 다를 수 있으므로, 실제 사용 시 자신의 `~/.claude/` 디렉토리를 확인한다.

## 플러그인 (예시)

### 자동화
- fireauto: 40개 AI 서비스 자동화, /loop /researcher /planner
- cli-anything: GUI를 CLI로 변환, /cli-anything
- team-assemble: 에이전트 팀 자동 구성, 'Assemble a team to...'

### 커뮤니케이션 (예시)
- gmail: 멀티 계정 이메일 관리
- google-calendar: 캘린더 통합

### 생산성 (예시)
- session-wrap: 세션 마무리 분석, /wrap
- say-summary: 음성 요약 (macOS hook)
- youtube-digest: 유튜브 요약/번역
- interactive-review: 웹 UI 인터랙티브 검토, /review
- doubt: 응답 재검증, 프롬프트에 !rv 추가

### 의사결정 (예시)
- agent-council: 멀티 AI 의견 수집, 'Summon the council'
- clarify: 모호한 요구사항 명확화, /clarify
- dev: Reddit/HN 커뮤니티 의견 수집

### 설정 (예시)
- everything-claude-code: 해커톤 설정 모음
- superpowers: 핵심 스킬 라이브러리

## 에이전트 요약 (예시)

### 추천 에이전트
1. architect - 시스템 설계
2. engineering-frontend-developer - 프론트엔드
3. engineering-backend-architect - 백엔드
4. engineering-security-engineer - 보안
5. code-reviewer - 코드 리뷰
6. build-error-resolver - 빌드 에러
7. planner - 계획 수립
8. tdd-guide - TDD 가이드
9. design-ui-designer - UI 디자인
10. testing-api-tester - API 테스트
11. testing-accessibility-auditor - 접근성
12. engineering-devops-automator - DevOps
13. engineering-rapid-prototyper - 프로토타입
14. doc-updater - 문서 업데이트
15. engineering-technical-writer - 기술 문서

## 명령어 요약 (예시)

### 추천 명령어
1. /plan - 구현 계획
2. /tdd - 테스트 주도 개발
3. /code-review - 코드 리뷰
4. /build-fix - 빌드 에러 수정
5. /debug - 체계적 디버깅
6. /verify - 전체 검증
7. /brainstorm - 아이디어 탐색
8. /implement - 서브에이전트 개발
9. /quality-gate - 포매팅/린트/타입
10. /wrap - 세션 마무리
11. /learn - 패턴 추출
12. /update-docs - 문서 생성
13. /e2e - E2E 테스트
14. /orchestrate - 에이전트 순차 실행
15. /clarify - 요구사항 명확화

## 스킬 카테고리별 요약 (예시)

### 핵심 스킬 (거의 모든 프로젝트에서 사용)
- coding-standards - KISS, DRY, YAGNI
- tdd-workflow - 테스트 주도 개발
- verification-loop - 자동 검증
- systematic-debugging - 체계적 디버깅

### 언어별 스킬 매핑
- TS/JS: frontend-patterns, backend-patterns, api-design (4개)
- Python: python-patterns, python-testing, django-* (4개)
- Go: golang-patterns, golang-testing (2개)
- Java: springboot-*, jpa-patterns (5개)
- Swift: swift-*, swiftui-patterns (4개)

### 인프라/DevOps 스킬
- docker-patterns, deployment-patterns, using-git-worktrees (3개)
- database-migrations, postgres-patterns, clickhouse-io (3개)

### 품질/보안 스킬
- e2e-testing, security-review, security-scan (5개)

### 콘텐츠/문서 스킬
- article-writing, content-engine, frontend-design, pptx (6개)
