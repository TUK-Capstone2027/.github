#!/usr/bin/env bash
# 모든 레포에 우선순위 라벨을 만들고, 우리 타입과 겹치는 GitHub 기본 라벨을 지운다.
# 이미 있는 라벨은 색과 설명만 새 값으로 바뀐다. (여러 번 실행해도 안전)
#
# 실행 위치: 로컬 PC, Git Bash
# 필요 조건: GitHub CLI 설치 및 로그인 (gh auth login), 각 레포 쓰기 권한
#
# 실행:  bash scripts/setup-labels.sh

ORG="TUK-Capstone2027"
REPOS="gateway-server detection-engine ml-experiments chat-web admin-desktop infra deliverables .github"

# 지울 기본 라벨 (Issue Type과 겹치거나 4인 팀에 필요 없는 것)
#   남기는 기본 라벨: duplicate, wontfix
REMOVE=("bug" "enhancement" "documentation" "good first issue" "help wanted" "invalid")

for repo in $REPOS; do
  R="$ORG/$repo"
  echo "== $R"

  gh label create "P0-긴급"  -R "$R" --force -c B60205 -d "데모·마감에 바로 영향. 다른 일보다 먼저 처리"
  gh label create "P1-높음"  -R "$R" --force -c D93F0B -d "이번 주 안에 처리"
  gh label create "P2-보통"  -R "$R" --force -c FEF2C0 -d "여유 있을 때 처리"
  gh label create "question" -R "$R" --force -c D876E3 -d "논의나 결정이 필요함"

  for old in "${REMOVE[@]}"; do
    gh label delete "$old" -R "$R" --yes >/dev/null 2>&1 && echo "삭제: $old"
  done
done

echo
echo "완료. 확인: gh label list -R $ORG/gateway-server"
