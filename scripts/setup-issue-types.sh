#!/usr/bin/env bash
# 조직에 Issue Type 8개를 만든다. (조직 전체에 한 번만 실행)
#
# 실행 위치: 로컬 PC, Git Bash
# 필요 조건:
#   1) GitHub CLI 설치 및 로그인 (gh auth login)
#   2) 조직 Owner 권한
#   3) 조직 관리 권한 추가 (한 번만):  gh auth refresh -h github.com -s admin:org
#
# 실행:  bash scripts/setup-issue-types.sh

ORG="TUK-Capstone2027"

add_type () {
  if gh api -X POST "orgs/$ORG/issue-types" \
      -f name="$1" -f color="$2" -f description="$3" -F is_enabled=true \
      --silent; then
    echo "생성: $1"
  else
    echo "실패: $1  (이미 있거나 권한이 없을 수 있음)"
  fi
}

add_type feat     green  "새 기능 추가, 동작이 바뀌는 수정"
add_type fix      red    "버그 수정"
add_type refactor yellow "동작은 그대로, 코드 구조만 개선"
add_type design   pink   "UI·CSS 변경"
add_type docs     blue   "README·문서"
add_type test     orange "테스트 추가·수정"
add_type chore    gray   "설정, 의존성, 빌드"
add_type ci       purple "GitHub Actions 등 CI"

echo
echo "현재 조직의 Issue Type 목록:"
gh api "orgs/$ORG/issue-types" --jq '.[] | "- \(.name) (\(.color // "색 없음"), 사용: \(.is_enabled))"'
