# 협업 규칙 (CONTRIBUTING)

TUK-Capstone2027 조직의 모든 레포에 적용되는 규칙입니다.
규칙을 바꿀 때는 이 문서를 PR로 수정하고 팀에 공지합니다.

---

## 한눈에 보기

1. **이슈**를 만들고 번호를 확인한다 → `#12`
2. **브랜치**를 만든다 → `feat/12-token-restore`
3. **커밋**한다 → `feat: Redis 토큰 매핑 저장 추가`
4. **PR**을 연다 → 제목 `feat: 토큰 복원 API 구현 (#12)`, 본문에 `Closes #12`
5. **리뷰어 1명 승인 + CI 통과** → **Squash and merge**
6. 이슈는 자동으로 닫히고, 브랜치는 자동으로 삭제된다

---

## 1. 타입

이슈 제목, 브랜치, 커밋, PR 제목에 모두 같은 타입을 씁니다.

| 타입 | 언제 쓰나 | 예시 |
|---|---|---|
| `feat` | 새 기능 추가, **동작이 바뀌는** 수정 | 토큰 복원 API 구현 |
| `fix` | 버그 수정 | 스트리밍 중 토큰이 잘리는 문제 수정 |
| `refactor` | **동작은 그대로**, 코드 구조만 개선 | 탐지 서비스 클래스 분리 |
| `design` | UI, CSS 변경 | 경고 창 버튼 배치 변경 |
| `docs` | README, 문서 | 실행 방법 추가 |
| `test` | 테스트 추가, 수정 | 조사 보정 단위 테스트 추가 |
| `chore` | 설정, 의존성, 빌드 | Spring Data JPA 의존성 추가 |
| `ci` | GitHub Actions 등 CI | 빌드 검사 추가 |

- `style`은 쓰지 않습니다. 관례상 `style`은 코드 포맷(들여쓰기 등)을 뜻해서 UI 디자인과 헷갈립니다. UI는 `design`입니다.
- 여러 타입이 섞이면 가장 중요한 하나를 고릅니다. 예) 기능을 만들면서 테스트도 추가했다면 `feat`

---

## 2. 이슈

- 모든 작업은 이슈에서 시작합니다. (오타 한 줄 같은 아주 작은 수정은 예외)
- 이슈를 만들 때 템플릿을 고릅니다: **기능 추가와 변경 / 버그 신고 / 기타 작업**
- 제목은 `타입: 설명` 형식입니다. 예) `feat: 토큰 복원 API 구현`
- **담당자(Assignee)** 와 **우선순위 라벨**을 꼭 지정합니다.

### Issue Type (작업 종류, 이슈당 하나)

| Type | 색 |
|---|---|
| feat | 초록 |
| fix | 빨강 |
| refactor | 노랑 |
| design | 분홍 |
| docs | 파랑 |
| test | 주황 |
| chore | 회색 |
| ci | 보라 |

기능 추가와 버그 신고 템플릿은 Type이 자동으로 붙습니다. 기타 작업 템플릿은 오른쪽 **Type**에서 직접 고릅니다.

### 라벨 (우선순위)

| 라벨 | 뜻 |
|---|---|
| `P0-긴급` | 데모나 마감에 바로 영향. 다른 일보다 먼저 처리 |
| `P1-높음` | 이번 주 안에 처리 |
| `P2-보통` | 여유 있을 때 처리 |
| `question` | 논의나 결정이 필요함 |

- 이슈 번호는 레포마다 따로 매겨집니다. 다른 레포의 이슈는 `TUK-Capstone2027/레포이름#번호`로 적습니다.

---

## 3. 브랜치

- `main`: 항상 동작하는 코드. **직접 push 금지** (룰셋으로 막혀 있음)
- 작업 브랜치 이름: `타입/이슈번호-영어-설명`

```
feat/12-token-restore
fix/27-stream-cut
docs/30-readme-setup
```

- **영어 소문자와 하이픈(-)만** 씁니다. 한글, 공백, 콜론(`:`)은 쓰지 않습니다. (`:`는 Git이 브랜치 이름으로 허용하지 않음)
- 브랜치 하나에는 이슈 하나만 담습니다.
- 작업을 시작할 때는 최신 main에서 브랜치를 만듭니다.

```bash
git switch main
git pull
git switch -c feat/12-token-restore
```

---

## 4. 커밋 메시지

```
타입: 무엇을 했는지
```

- 설명은 한국어로 씁니다. 50자 안쪽, 끝에 마침표는 붙이지 않습니다.
- "~추가", "~수정", "~삭제", "~변경"처럼 **한 일**로 끝냅니다.
- 커밋 하나에는 한 가지 일만 담습니다.

좋은 예

```
feat: Redis 토큰 매핑 저장 추가
fix: 청크 경계에서 토큰 복원 실패 수정
test: 조사 보정 단위 테스트 추가
```

나쁜 예

```
수정함           ← 타입이 없고, 무엇을 고쳤는지 알 수 없음
feat: 이것저것    ← 내용이 없음
```

> Squash merge를 쓰기 때문에 main에는 **PR 제목이 커밋 한 줄**로 남습니다.
> 브랜치 안의 커밋은 조금 자유로워도 되지만 형식은 지킵니다.

---

## 5. Pull Request

- 제목: `타입: 설명 (#이슈번호)` — 예) `feat: 토큰 복원 API 구현 (#12)`
- 본문: PR 템플릿을 채웁니다. `Closes #12`가 있어야 머지할 때 이슈가 자동으로 닫힙니다.
- 머지 조건: **리뷰어 1명 이상 승인 + CI(`build`) 통과**
- 머지 방식: **Squash and merge만** 사용합니다.
- 승인을 받으면 **PR 작성자가 직접** 머지합니다.
- 아직 작업 중이면 **Draft PR**로 엽니다.
- PR은 작게 유지합니다. 변경이 400줄을 넘으면 나눌 수 있는지 먼저 봅니다. (자동 생성 파일, lock 파일 제외)

---

## 6. 코드 리뷰

- 리뷰 요청을 받으면 가능하면 **24시간 안에** 응답합니다. 바로 못 보면 "내일 볼게요" 한마디라도 남깁니다.
- 코멘트 앞에 무게를 붙입니다.

| 접두어 | 뜻 |
|---|---|
| `[필수]` | 고치지 않으면 승인하지 않음 (버그, 보안, 규칙 위반) |
| `[제안]` | 고치면 더 좋음. 반영 여부는 작성자가 판단 |
| `[질문]` | 이해가 안 돼서 묻는 것 |

- 코드를 평가하고, 사람을 평가하지 않습니다.
- 모든 코멘트가 해결(Resolve)되어야 머지할 수 있습니다.

---

## 7. 코드 스타일

### 포맷은 도구에 맡깁니다

들여쓰기나 줄바꿈을 두고 논쟁하지 않도록 포맷은 도구가 정합니다. 커밋 전에 포매터를 돌립니다.

| 레포 | 도구 | 들여쓰기 |
|---|---|---|
| gateway-server (Java) | IntelliJ 기본 포매터 (Spotless 도입 검토) | 4칸 |
| chat-web, admin-desktop (TS) | ESLint + Prettier (`npm run format`) | 2칸 |
| detection-engine, ml-experiments (Python) | Ruff (`ruff format .`) | 4칸 |

- 프론트엔드와 Python 레포는 CI가 포맷을 검사합니다. 실패하면 위 명령을 실행하고 다시 커밋합니다.
- 줄바꿈은 LF, 인코딩은 UTF-8입니다. (`.gitattributes`로 통일)

### 이름 규칙

| 대상 | 규칙 | 예 |
|---|---|---|
| Java 클래스 | PascalCase | `TokenRestoreService` |
| Java 메서드, 변수 | camelCase | `restoreToken` |
| 상수 | UPPER_SNAKE_CASE | `MAX_TOKEN_LENGTH` |
| Java 패키지 | 소문자 | `com.tukcapstone.s1_4.gateway` |
| Python 함수, 변수, 파일 | snake_case | `detect_entities`, `ner_service.py` |
| Python 클래스 | PascalCase | `NerDetector` |
| React 컴포넌트, 파일 | PascalCase | `WarningDialog.tsx` |
| TS 함수, 변수 | camelCase | `sendMessage` |
| DB 테이블, 컬럼 | snake_case, 테이블은 단수형 | `detection_log`, `created_at` |
| REST URL | kebab-case, 복수 명사 | `/api/v1/detection-logs` |
| 환경 변수 | UPPER_SNAKE_CASE | `OPENAI_API_KEY` |

- 이름은 줄여 쓰지 않습니다. `tkn` 대신 `token`, `res` 대신 `response` (반복문의 `i`, `j` 정도는 허용)
- boolean은 `is`, `has`, `can`으로 시작합니다. 예) `isMasked`, `has_secret`

---

## 8. 주석

- **무엇**은 코드가 말하게 하고, 주석에는 **왜**를 씁니다.

```java
// 나쁜 예: 버퍼에 문자를 추가한다
// 좋은 예: 스트리밍 청크가 토큰 중간에서 끊길 수 있어서, ']'가 나올 때까지 버퍼에 모은다
```

- TODO는 이슈 번호와 함께 씁니다. 번호 없는 TODO는 남기지 않습니다.

```java
// TODO(#27): 조사 '와/과' 보정 추가
```

- 다른 모듈에서 호출하는 메서드와 API(서비스, 컨트롤러, 탐지 엔진 엔드포인트)에는 문서 주석을 답니다. Java는 Javadoc, Python은 docstring, TS는 JSDoc을 씁니다.
- 주석으로 막아 둔 옛 코드는 커밋하지 않습니다. 기록은 Git에 남아 있습니다.
- 주석은 한국어로 써도 됩니다.

---

## 9. 보안과 금지 사항

이 프로젝트는 민감정보를 보호하는 게이트웨이입니다. 우리 레포에서 정보가 새면 심사에서 치명적입니다.

- `.env`, API 키, 비밀번호를 커밋하지 않습니다. 필요한 변수는 `.env.example`에 **이름만** 적습니다.
- **실수로 키를 올렸다면 파일을 지우는 것으로 끝나지 않습니다.** Git 기록에 남기 때문에, 바로 키를 폐기하고 재발급한 뒤 팀에 알립니다.
- 테스트 데이터에는 **가짜 개인정보만** 씁니다. 실제 이름, 전화번호, 주민번호, 회사 자료는 쓰지 않습니다.
- 프론트엔드(`chat-web`, `admin-desktop`)의 `.env`에는 비밀값을 넣지 않습니다. `VITE_`로 시작하는 변수는 빌드 결과물에 그대로 노출됩니다. 외부 LLM API 키는 `gateway-server`에만 둡니다.
- 모델 가중치(`*.pt`, `*.safetensors`)와 데이터셋은 Git에 올리지 않습니다. 비공개 Hugging Face Hub나 S3에 둡니다.
- Java↔Python 인터페이스(요청과 응답 JSON)를 바꿀 때는 노션 명세를 먼저 고치고 팀에 공지합니다.

---

## 10. 레포 목록

| 레포 | 내용 | 언어 |
|---|---|---|
| `gateway-server` | 게이트웨이, 관리자 API, 배치 | Java, Spring Boot |
| `detection-engine` | NER, RAG 탐지 API | Python, FastAPI |
| `ml-experiments` | 모델 학습, 실험, 평가 | Python, Jupyter |
| `chat-web` | 사용자 채팅 웹 | TypeScript, React |
| `admin-desktop` | 관리자 데스크톱 앱 | TypeScript, Electron |
| `infra` | Docker Compose, 배포 설정 | YAML, Shell |
| `docs` | 제안서, 발표자료 등 학교 제출물 | - |
| `.github` | 이 문서, 이슈와 PR 템플릿 | - |
