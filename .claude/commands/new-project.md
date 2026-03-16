새 프로젝트를 생성합니다. 다음 절차를 따르세요:

1. 사용자에게 프로젝트에 대해 질문하세요:
   - 무엇을 만들려는가 (목적, 대상 사용자)
   - 선호하는 기술 스택이 있는가
   - 프로젝트 규모 (소규모 스크립트, 중규모 앱, 대규모 시스템)
   - 특수 요구사항 (보안, 성능, 접근성, 국제화 등)

2. project-orchestrator 스킬을 참조하여:
   - 기술 스택을 결정하고
   - 글로벌 스킬/에이전트/명령어를 매핑하고
   - 부족한 도구는 smart-skill-finder로 탐색하세요

3. 다음 파일들을 생성하세요:
   - CLAUDE.md (프로젝트 루트, 200줄 이내)
   - .claude/settings.json (훅 포함)
   - .claude/skills/output-rules/SKILL.md (필수)
   - .claude/commands/dev-docs.md
   - .claude/commands/dev-docs-update.md
   - .claude/scripts/ (필요한 훅 스크립트)
   - dev/active/ 디렉토리

4. CLAUDE.md에 반드시 포함할 것:
   - Output 규칙 (큰 따옴표/작은 따옴표, 짝대기 규칙)
   - 빠른 명령어 표
   - dev docs 시스템 지침
   - 글로벌 자산 활용 가이드

5. 생성 완료 후 /project-review로 품질 검증하세요.
