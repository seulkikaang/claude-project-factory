# Project Factory

Claude Code 프로젝트를 최상의 퀄리티로 자동 생성해주는 메타-프로젝트.

사용자의 요구사항을 분석하여 CLAUDE.md, settings.json, 훅, 스킬, 명령어를 포함한 완성된 프로젝트 구조를 생성한다.

## 설치

```bash
git clone https://github.com/seulkikaang/claude-project-factory.git
cd claude-project-factory
claude  # Claude Code 실행
```

## 사용법

### 새 프로젝트 만들기

Claude Code에서:
```
/new-project
```

사용자의 요구사항을 분석하여 최적의 프로젝트를 구성한다.

### 주요 명령어

| 명령어 | 설명 |
|--------|------|
| `/new-project` | 프로젝트 생성 마법사 |
| `/setup-hooks` | 훅 자동 구성 |
| `/find-tools` | 스킬/에이전트 탐색 |
| `/dev-docs` | 개발 문서 생성 |
| `/dev-docs-update` | 개발 문서 갱신 |
| `/project-review` | 품질 검증 |
| `/code-review` | 코드 리뷰 |

## 구조

```
project-factory/
  CLAUDE.md                          - 프로젝트 메인 지침
  README.md                          - 이 파일
  .claude/
    settings.json                    - 훅/권한 설정
    settings.local.json              - 개인 설정 (git 제외)
    skills/
      project-orchestrator/
        SKILL.md                     - 프로젝트 구성 핵심 로직
        references/
          global-assets.md           - 글로벌 자산 카탈로그
          templates.md               - 프로젝트 템플릿
      output-rules/
        SKILL.md                     - Output 규칙 강제
      smart-skill-finder/
        SKILL.md                     - 스킬 탐색/생성 가이드
      hook-configurator/
        SKILL.md                     - 훅 자동 구성
    commands/
      new-project.md                 - /new-project
      dev-docs.md                    - /dev-docs
      dev-docs-update.md             - /dev-docs-update
      setup-hooks.md                 - /setup-hooks
      find-tools.md                  - /find-tools
      project-review.md              - /project-review
      code-review.md                 - /code-review
    scripts/
      skill-activator.sh             - 스킬 자동 활성화
      edit-tracker.sh                - 편집 추적
      build-checker.sh               - 빌드 검증
      output-rules-check.sh          - Output 규칙 검사
  dev/
    active/                          - 활성 작업 dev docs
```

## 글로벌 자산 연동

이 프로젝트는 `~/.claude/`에 글로벌 설치된 자산(스킬, 에이전트, 플러그인, 명령어)을 활용한다.
설치되지 않은 스킬이 필요하면 `/find-tools`를 통해 탐색하거나 skill-creator로 새로 생성한다.

## 커스터마이즈

- **Output 규칙**: `.claude/skills/output-rules/SKILL.md`에서 프로젝트별 문체 규칙을 정의할 수 있다 (현재는 예시로 따옴표/대시 규칙이 포함됨)
- **훅**: `.claude/settings.json`의 hooks를 프로젝트에 맞게 수정
- **플러그인 목록**: `.claude/skills/project-orchestrator/references/global-assets.md`는 예시이며, 자신의 설치 환경에 맞게 업데이트
