#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
repo=moinnuddinnn/atlas
[[ $(gh api user --jq .login) == moinnuddinnn ]] || { echo "Check active GitHub account"; exit 1; }
[[ $(git branch --show-current) == main && -z $(git status --porcelain) ]] || { echo "Use a clean main branch"; exit 1; }
url=https://github.com/$repo.git
remote=$(git remote get-url origin 2>/dev/null || true)
case "$remote" in
  *.bundle) git remote rename origin bundle ;;
  "$url"|"") ;;
  *) echo "Unexpected origin"; exit 1 ;;
esac
gh repo create "$repo" --private --description "ATLAS cloud reliability research and automation"
git remote get-url origin >/dev/null 2>&1 || git remote add origin "$url"
git config --local credential.https://github.com.helper "!gh auth git-credential"
git push --atomic -u origin main refs/tags/v0.0.1
gh repo view "$repo" --json url
