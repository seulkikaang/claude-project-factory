현재 프로젝트의 기술 스택을 분석하여 최적의 훅을 자동 구성합니다.

1. 프로젝트 분석:
   - package.json, pyproject.toml, go.mod, pom.xml 등 확인
   - 사용 중인 프레임워크와 도구 파악
   - 기존 .claude/settings.json 확인

2. 훅 구성 원칙:

### 모든 프로젝트 공통
- UserPromptSubmit: 스킬 자동 활성화 (skill-activator.sh)
- PostToolUse (Write|Edit): 편집 추적 (edit-tracker.sh)
- Stop: Output 규칙 자가 점검
- SessionStart: git status + 활성 작업 표시

### TypeScript/JavaScript 프로젝트 추가
- Stop: tsc --noEmit로 타입 체크
- 매칭 스킬: frontend-patterns, backend-patterns, coding-standards

### Python 프로젝트 추가
- Stop: mypy 또는 py_compile 체크
- 매칭 스킬: python-patterns, python-testing

### Go 프로젝트 추가
- Stop: go build, go vet 체크
- 매칭 스킬: golang-patterns, golang-testing

### Java/Spring 프로젝트 추가
- Stop: mvn compile 또는 gradle build 체크
- 매칭 스킬: springboot-patterns, springboot-tdd

3. .claude/settings.json 생성 또는 업데이트
4. 필요한 스크립트를 .claude/scripts/에 생성
5. 권한 설정 (allow/deny) 구성

주의: 기존 설정이 있으면 덮어쓰지 말고 병합하세요.
