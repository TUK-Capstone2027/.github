<div align="center">

# 🛡️ 한국어 기반 민감정보 보호를 위한 양방향 생성형 AI 보안 게이트웨이

**A Bidirectional Generative AI Security Gateway for Korean Sensitive Information Protection**

한국공학대학교 컴퓨터공학부 2027 종합설계 · S1-4

</div>

---

## 📌 프로젝트 소개

생성형 AI를 업무에 쓰는 회사가 늘면서, 직원이 입력한 프롬프트를 통해 개인정보와 회사 기밀이 외부로 새는 사고도 함께 늘고 있습니다.
사용을 막으면 생산성을 잃고, 기존 보안 도구는 정보를 가리기만 해서 AI의 답변을 그대로 업무에 쓰기 어렵습니다.

이 프로젝트는 **사용자와 외부 LLM 사이에서 동작하는 보안 게이트웨이**입니다.
요청 방향에서는 민감정보를 찾아 가명 토큰으로 바꿔 보내고, 응답 방향에서는 토큰을 원래 값으로 되돌려 사용자에게 보여 줍니다.

| 사용자가 입력한 것 | 외부 LLM이 받는 것 | 사용자가 받는 답변 |
|---|---|---|
| 홍길동 고객(010-1234-5678)에게 보낼 사과 메일 써줘 | `[이름_1]` 고객(`[전화_1]`)에게 보낼 사과 메일 써줘 | **홍길동** 고객님께, 불편을 드려 죄송합니다… |

> 원문 민감정보는 밖으로 나가지 않고, 사용자는 평소처럼 생성형 AI를 쓸 수 있습니다.

---

## ✨ 주요 기능

- **다층 탐지**
  - 정규식·사전 매칭: 주민번호, 카드번호, API Key 등 형식이 정해진 값과 회사가 등록한 기밀 용어
  - 한국어 NER: 이름, 주소, 기관명처럼 형식이 없는 개인정보
  - RAG: 회사가 등록한 기밀 문서와 비슷한 내용이 들어간 입력
- **위험도 정책**: 정보 유형, 회사 지정 등급, 탐지 신뢰도로 Level 0~3을 매겨 허용·가명화·경고·차단
- **가역 토큰화와 스트리밍 복원**: 스트리밍 응답에서도 토큰을 실시간으로 원래 값으로 복원
- **한국어 조사 보정**: 복원 후 `홍길동가` → `홍길동이`처럼 받침에 맞게 조사를 고침
- **경고 후 사용자 선택**: 기밀 문서와 비슷한 입력은 바로 막지 않고, 가리고 보내기 · 수정하기 · 사유 입력 후 보내기 중 사용자가 선택

---

## 🏗️ 시스템 구조

```mermaid
flowchart LR
    U[사용자<br/>채팅 웹] -->|프롬프트| G[보안 게이트웨이<br/>Spring Boot]
    G -->|탐지 요청| E[탐지 엔진<br/>FastAPI · NER · RAG]
    E -->|탐지 결과| G
    G -->|가명화된 프롬프트| L[외부 LLM]
    L -->|토큰이 담긴 응답| G
    G -->|원래 값으로 복원| U
    A[관리자 앱<br/>Electron] -->|정책 · 사전 · 기밀 문서 관리| G
```

---

## 🧰 기술 스택

| 구분 | 기술 |
|---|---|
| 게이트웨이 · 관리 API | Java 21, Spring Boot, Spring Batch |
| 탐지 엔진 | Python, FastAPI, PyTorch |
| 데이터 | PostgreSQL (pgvector), Redis, Kafka |
| 프론트엔드 | React, TypeScript, Vite / Electron |
| 인프라 | Docker Compose, AWS, GitHub Actions |

### 직접 개발 / 활용 기술 구분

| 직접 개발 | 활용 (차용) |
|---|---|
| 보안 게이트웨이, 위험도 정책 엔진, 가역 토큰화·스트리밍 복원, 조사 보정, RAG 판정 파이프라인 | KLUE-RoBERTa (미세조정), 임베딩 모델, 판정 LLM, 외부 LLM API |

---

## 📁 레포지토리

| 레포 | 설명 |
|---|---|
| [gateway-server](https://github.com/TUK-Capstone2027/gateway-server) | 보안 게이트웨이, 관리자 API, 기밀 문서 수집 배치 |
| [detection-engine](https://github.com/TUK-Capstone2027/detection-engine) | NER · RAG 기반 민감정보 탐지 API |
| [ml-experiments](https://github.com/TUK-Capstone2027/ml-experiments) | 모델 학습, 실험, 성능 평가 |
| [chat-web](https://github.com/TUK-Capstone2027/chat-web) | 사용자 채팅 웹 |
| [admin-desktop](https://github.com/TUK-Capstone2027/admin-desktop) | 관리자 데스크톱 앱 |
| [infra](https://github.com/TUK-Capstone2027/infra) | Docker Compose, 배포 설정 |

---

## 👥 팀원

| 이름 | GitHub | 주 담당 |
|---|---|---|
| 류상진 (팀장) | [@Rael0515](https://github.com/Rael0515) | RAG 기밀 탐지, 백엔드 |
| 오민호 |  | 한국어 NER |
| 임동규 |  | 한국어 NER |
| 이호현 |  | 보안 |

> 전원이 AI · 백엔드 · 프론트엔드를 나눠 맡는 풀스택 구성입니다.

---

## 🗓️ 일정

| 시기 | 내용 |
|---|---|
| 2026.12 | 분석 · 설계 |
| 2026 겨울방학 | 게이트웨이, 탐지, 토큰화·복원, 기밀 탐지 기본 기능 개발 |
| 2027.03 | 상세설계서 · 시제품 |
| 2027.04 | 데모 발표 |
| 2027.06 | 최종 데모 |
| 2027.09 | 공학대전 전시 · 졸업논문 |
| 2027.10 | 소스 제출 |

---

## 🚀 처음 시작하기

클론부터 모든 서비스 실행까지는 [ONBOARDING.md](https://github.com/TUK-Capstone2027/.github/blob/main/ONBOARDING.md)를 순서대로 따라 해 주세요.

---

## 🤝 협업 규칙

이슈, 브랜치, 커밋, PR 규칙은 [CONTRIBUTING.md](https://github.com/TUK-Capstone2027/.github/blob/main/CONTRIBUTING.md)를 참고해 주세요.
