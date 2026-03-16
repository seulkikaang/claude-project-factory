---
name: smart-skill-finder
description: 프로젝트에 필요한 스킬, 에이전트, 플러그인을 자동으로 탐색하고 추천하는 스킬. 글로벌 설치 목록에서 먼저 찾고, 없으면 find-skill(npx skills find)로 웹 검색, 그래도 없으면 skill-creator로 새로 만든다. '스킬 찾아', 'find skill', '도구 추천', '뭐 쓰면 좋을까', 'what tools' 등의 요청 시 사용.
---

# Smart Skill Finder

프로젝트에 필요한 도구를 3단계로 탐색한다.

## 탐색 전략

### 1단계: 글로벌 설치 목록 검색

먼저 이미 설치된 자산에서 찾는다:

#### 글로벌 스킬 (84개)
주요 카테고리:
- 개발 방법론: tdd-workflow, agentic-engineering, autonomous-loops, verification-loop, systematic-debugging 등 9개
- TypeScript/JS: coding-standards, backend-patterns, frontend-patterns, api-design - 4개
- Python: python-patterns, python-testing, django-patterns, django-security - 4개
- Go: golang-patterns, golang-testing - 2개
- Java/Spring: springboot-patterns, springboot-security, springboot-tdd, springboot-verification, jpa-patterns - 5개
- Swift: swift-concurrency-6-2, swift-actor-persistence, swift-protocol-di-testing, swiftui-patterns - 4개
- DB: postgres-patterns, clickhouse-io, database-migrations - 3개
- 테스트/품질: e2e-testing, security-review, security-scan, eval-harness, verification-before-completion - 5개
- 문서/콘텐츠: article-writing, content-engine, pptx, pptx-to-markdown, frontend-design, investor-materials - 6개
- 에이전트 패턴: agent-harness-construction, subagent-driven-development, dispatching-parallel-agents, cost-aware-llm-pipeline, enterprise-agent-ops - 5개
- DevOps: deployment-patterns, docker-patterns, using-git-worktrees - 3개

#### 글로벌 에이전트 (95개)
주요 그룹:
- Engineering: 12개 (architect, frontend, backend, mobile, devops, security, AI, data 등)
- Design: 8개 (brand, UI, UX, image prompt 등)
- Marketing: 11개 (content, growth, SNS 각 플랫폼별)
- Testing: 7개 (API, performance, accessibility, evidence 등)
- Product: 4개 (nudge, feedback, sprint, trend)
- Project Management: 5개 (shepherd, experiment, studio 등)
- Support: 6개 (responder, analytics, finance, infra 등)
- Specialized: 11개 (cultural, developer advocate, XR, terminal 등)
- 기타: code-reviewer, build-error-resolver, doc-updater, e2e-runner, tdd-guide, planner 등

#### 글로벌 플러그인 (17개)
- 자동화: fireauto, cli-anything, team-assemble
- 커뮤니케이션: gmail, google-calendar, kakaotalk
- 생산성: session-wrap, say-summary, youtube-digest, interactive-review, doubt
- 의사결정: agent-council, clarify, dev
- 설정: everything-claude-code, superpowers

#### 글로벌 명령어 (52개)
주요: /brainstorm, /plan, /write-plan, /orchestrate, /tdd, /e2e, /implement, /execute-plan,
/code-review, /quality-gate, /verify, /build-fix, /debug, /learn, /skill-create,
/update-docs, /update-codemaps, /wrap, /checkpoint, /loop-start, /pm2 등

### 2단계: 웹 검색 (find-skill)

글로벌에 없으면 find-skill 스킬을 이용한다:

```bash
npx skills find [검색어]
```

검색 팁:
- 구체적 키워드 사용: 'react testing'이 'testing'보다 좋다
- 대안 용어 시도: 'deploy'가 안 되면 'deployment', 'ci-cd' 시도
- 인기 소스 확인: vercel-labs/agent-skills, ComposioHQ/awesome-claude-skills

설치:
```bash
npx skills add [owner/repo@skill] -g -y
```

웹 브라우징: https://skills.sh/ 에서 직접 탐색 가능

### 3단계: 새로 만들기 (skill-creator)

검색으로도 없으면 직접 만든다:

1. /skill-create 명령어 사용 또는
2. skill-creator 스킬 활용:
   - 용도 정의
   - SKILL.md 작성 (YAML frontmatter + 본문)
   - 테스트
   - 프로젝트에 포함

새 스킬 작성 시 필수 체크:
- [ ] 폴더명 kebab-case
- [ ] SKILL.md 정확한 파일명
- [ ] YAML frontmatter에 name과 description 포함
- [ ] description에 'what'과 'when' 모두 포함
- [ ] 본문 500줄 이내 (상세 내용은 references/로)
- [ ] XML 태그(<>) 없음

## 추천 알고리즘

프로젝트 정보를 기반으로 추천 우선순위를 결정한다:

1. 기술 스택에 직접 매칭되는 스킬 (필수)
2. 개발 방법론 스킬 (coding-standards, tdd-workflow - 거의 필수)
3. 프로젝트 규모에 따른 에이전트 (대규모면 architect, planner)
4. 특수 요구사항 에이전트 (보안이면 security-engineer, 접근성이면 accessibility-auditor)
5. 생산성 플러그인 (clarify, doubt, interactive-review)
6. 워크플로우 명령어
