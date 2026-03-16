개발 문서 시스템을 초기화합니다.

현재 승인된 계획이나 작업 내용을 기반으로 dev docs를 생성하세요:

1. 작업 디렉토리 생성:
```bash
mkdir -p dev/active/[task-name]/
```

2. 세 개의 문서 생성:

### [task-name]-plan.md
- 승인된 계획의 전체 내용
- 실행 단계별 상세 설명
- 예상 결과물
- 의존성 및 리스크

### [task-name]-context.md
- 핵심 파일 목록과 역할
- 주요 결정사항 및 이유
- 아키텍처 관련 메모
- 외부 의존성 정보
- Last Updated: [timestamp]

### [task-name]-tasks.md
- [ ] 체크리스트 형식의 작업 목록
- 각 작업에 예상 소요 시간
- 작업 간 의존관계 표시
- Last Updated: [timestamp]

3. 필요한 경우 추가 리서치를 수행하여 빈 곳을 채우세요.

4. 모든 문서에 Output 규칙을 적용하세요:
   - 대화 인용만 큰 따옴표, 일반 인용은 작은 따옴표
   - em dash 대신 하이픈 사용
