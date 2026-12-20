# 온보딩 (처음 시작하기)

처음 개발 환경을 만드는 순서입니다. 순서대로 따라 하면 30분 안에 모든 서비스를 띄워 볼 수 있습니다 (내려받는 시간 포함). 자세한 내용과 문제 해결은 각 레포 README에 있습니다.

명령은 Windows(PowerShell)와 macOS(터미널)에서 같습니다. 다른 곳만 따로 적었습니다.

## 1. 설치

| 프로그램       | 버전                     | 확인 명령                                                             | 쓰는 레포                        |
| -------------- | ------------------------ | --------------------------------------------------------------------- | -------------------------------- |
| Git            | 최신                     | `git --version`                                                       | 전부                             |
| Docker Desktop | 최신                     | `docker compose version`                                              | infra, gateway-server(테스트)    |
| JDK            | 21                       | Windows `& "$env:JAVA_HOME\bin\java" -version`, macOS `java -version` | gateway-server                   |
| Python         | 3.11                     | Windows `py -3.11 -V`, macOS `python3.11 -V`                          | detection-engine, ml-experiments |
| Node.js        | 24 이상 (24 또는 26 LTS) | `node -v`                                                             | chat-web, admin-desktop          |
| VS Code        | 최신                     |                                                                       | 프론트엔드, Python               |
| IntelliJ IDEA  | 최신 (선택)              |                                                                       | gateway-server                   |

- Docker Desktop은 설치 뒤 실행해 둡니다. 꺼져 있으면 infra가 뜨지 않습니다.
- JDK 21
  - Windows: 설치 뒤 환경 변수 `JAVA_HOME`을 JDK 21 폴더로 지정합니다.
  - macOS: JDK 21 설치 파일로 설치하면 `java -version`이 21로 나옵니다.
- Python 3.11
  - Windows: python.org에서 3.11.9의 Windows installer (64-bit)를 받습니다 (3.11의 마지막 Windows 설치 파일).
  - macOS: python.org의 3.11 설치 파일이나 `brew install python@3.11`로 설치합니다.

## 2. 클론

한 폴더에 모든 레포를 받습니다. 폴더 이름은 자유입니다.

```sh
mkdir TUK-Capstone2027
cd TUK-Capstone2027
git clone https://github.com/TUK-Capstone2027/infra.git
git clone https://github.com/TUK-Capstone2027/gateway-server.git
git clone https://github.com/TUK-Capstone2027/detection-engine.git
git clone https://github.com/TUK-Capstone2027/chat-web.git
git clone https://github.com/TUK-Capstone2027/admin-desktop.git
git clone https://github.com/TUK-Capstone2027/ml-experiments.git
```

- docs는 학교 제출물만 있는 비공개 레포라서 개발에는 필요 없습니다.
- 아래 단계는 모두 이 폴더에서 시작합니다. 서버는 터미널을 계속 차지하므로 단계마다 새 터미널을 엽니다.
- `cp`는 PowerShell에서도 그대로 됩니다.

## 3. infra (PostgreSQL 5432, Redis 6379)

```sh
cd infra
cp .env.example .env
docker compose up -d --wait
docker compose ps
```

- postgres가 `Up (healthy)`, redis가 `Up`이면 정상입니다. 처음에는 이미지를 받느라 1~2분 걸립니다.

## 4. gateway-server (gateway 8080, admin-api 8081)

터미널 하나에서 gateway를 띄웁니다.

Windows

```powershell
cd gateway-server
cp .env.example .env
.\gradlew :gateway:bootRun
```

macOS

```sh
cd gateway-server
cp .env.example .env
./gradlew :gateway:bootRun
```

새 터미널에서 gateway-server 폴더로 가서 admin-api를 띄웁니다.

- Windows: `.\gradlew :admin-api:bootRun`
- macOS: `./gradlew :admin-api:bootRun`

확인

- <http://localhost:8080/actuator/health>와 <http://localhost:8081/actuator/health>가 `{"status":"UP"}`이면 정상입니다.
- 처음에는 Gradle과 라이브러리를 받느라 몇 분 걸립니다.
- 외부 LLM 키(Gemini)는 LLM 기능을 개발할 때 gateway-server `.env`의 `LLM_API_KEY`에 넣습니다. 헬스 체크에는 필요 없습니다.

## 5. detection-engine (8000)

Windows

```powershell
cd detection-engine
py -3.11 -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements-dev.txt
cp .env.example .env
uvicorn app.main:app --reload --port 8000
```

macOS

```sh
cd detection-engine
python3.11 -m venv .venv
source .venv/bin/activate
pip install -r requirements-dev.txt
cp .env.example .env
uvicorn app.main:app --reload --port 8000
```

- <http://localhost:8000/health>가 `{"status":"ok"}`이면 정상입니다.
- 새 터미널에서 다시 실행할 때는 가상환경부터 켭니다 (위 명령의 세 번째 줄).

## 6. chat-web (5173)

```sh
cd chat-web
npm ci
cp .env.example .env
npm run dev
```

- 브라우저에서 <http://localhost:5173>을 열면 chat-web 시작 화면이 나옵니다.

## 7. admin-desktop (화면 개발 서버 5174)

```sh
cd admin-desktop
npm ci
cp .env.example .env
npm run dev
```

- Electron 창에 admin-desktop 시작 화면이 뜹니다. 처음 `npm ci`는 Electron을 내려받느라 시간이 걸립니다.

## 8. ml-experiments (노트북을 다룰 사람)

Windows

```powershell
cd ml-experiments
py -3.11 -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt -r requirements-dev.txt
nbstripout --install
```

macOS

```sh
cd ml-experiments
python3.11 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt -r requirements-dev.txt
nbstripout --install
```

- 공개 레포입니다. 실제 개인정보와 데이터셋, 가중치는 올리지 않습니다.
- `nbstripout --install`은 클론마다 꼭 한 번 실행합니다. 커밋할 때 노트북 출력이 자동으로 빠집니다.

## 9. 확인 목록

| 서비스           | 확인 방법                               | 정상                                |
| ---------------- | --------------------------------------- | ----------------------------------- |
| infra            | infra 폴더에서 `docker compose ps`      | postgres `Up (healthy)`, redis `Up` |
| gateway          | <http://localhost:8080/actuator/health> | `{"status":"UP"}`                   |
| admin-api        | <http://localhost:8081/actuator/health> | `{"status":"UP"}`                   |
| detection-engine | <http://localhost:8000/health>          | `{"status":"ok"}`                   |
| chat-web         | <http://localhost:5173>                 | chat-web 시작 화면                  |
| admin-desktop    | `npm run dev`                           | Electron 창                         |

## 10. 끄기

- 서버는 각 터미널에서 `Ctrl+C`를 누릅니다 (macOS도 같음).
- infra는 `docker compose stop`으로 멈춥니다. DB 데이터는 남습니다.

## 11. 개발 시작

- 작업 순서(이슈, 브랜치, 커밋, PR)는 [CONTRIBUTING.md](CONTRIBUTING.md)를 따릅니다.
- 다른 팀원의 PR이 머지되면 해당 레포에서 `git switch main`, `git pull`을 하고, 패키지가 바뀌었으면 `npm ci`나 `pip install -r ...`을 다시 실행합니다.
- 프론트엔드 레포를 VS Code로 열면 추천 확장(ESLint, Prettier) 설치 알림이 뜹니다. 설치하면 저장할 때 코드 모양이 정리됩니다.

## 자주 막히는 곳

| 증상                                                         | 해결                                                                                                                                            |
| ------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| `failed to connect to the docker API`                        | Docker Desktop이 꺼져 있습니다. 실행한 뒤 다시 시도합니다                                                                                       |
| health가 `DOWN`, `Connection to localhost:5432 refused`      | infra가 꺼져 있습니다. 3단계를 다시 합니다                                                                                                      |
| `Port 8080 was already in use`                               | 다른 프로그램이 8080을 씁니다. gateway-server `.env`의 `GATEWAY_PORT`를 8090처럼 바꾸고, chat-web `.env`의 `GATEWAY_URL`도 같은 포트로 바꿉니다 |
| `Cannot find a Java installation ... languageVersion=21`     | JDK 21이 없거나 Windows의 `JAVA_HOME`이 다른 JDK를 가리킵니다                                                                                   |
| `Activate.ps1 파일을 로드할 수 없습니다` (Windows)           | `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`를 한 번 실행합니다                                                                        |
| `Port 5173 is already in use`, `Port 5174 is already in use` | 다른 개발 서버가 떠 있습니다. 그 터미널을 끄고 다시 실행합니다                                                                                  |

더 자세한 문제 해결은 각 레포 README의 "문제가 생기면"에 있습니다.
