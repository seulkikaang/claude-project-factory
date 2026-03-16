생성된 프로젝트 설정의 품질을 검증합니다.

다음 체크리스트를 점검하고 결과를 보고하세요:

## 필수 항목 (하나라도 실패하면 수정 필요)

- [ ] CLAUDE.md 존재 여부
- [ ] CLAUDE.md 200줄 이내
- [ ] Output 규칙 포함 (큰 따옴표/작은 따옴표, 짝대기 규칙)
- [ ] .claude/settings.json 존재 여부
- [ ] 훅 설정 포함 (최소 UserPromptSubmit, Stop)
- [ ] output-rules 스킬 포함
- [ ] dev docs 시스템 설정 (dev/active/ 디렉토리)
- [ ] 슬래시 명령어 등록 (최소 /dev-docs, /dev-docs-update)

## 권장 항목 (없어도 되지만 있으면 좋은 것)

- [ ] 기술 스택에 맞는 스킬 매핑
- [ ] 프로젝트 전용 도메인 스킬
- [ ] SessionStart 훅 (컨텍스트 주입)
- [ ] PostToolUse 훅 (편집 추적)
- [ ] 빌드 검증 스크립트
- [ ] 문서 구조 (docs/ARCHITECTURE.md 등)
- [ ] .claude/settings.local.json (개인 설정 분리)

## 보고 형식

```
========================================
  PROJECT REVIEW RESULTS
========================================

  필수: X/8 통과
  권장: Y/7 통과

  [PASS] 항목명
  [FAIL] 항목명 - 수정 방법

  총평: ...
========================================
```

실패 항목이 있으면 자동으로 수정을 제안하세요.
