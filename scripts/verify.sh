#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
repo=moinnuddinnn/atlas
fail() { echo "$1" >&2; exit 1; }
[[ $(gh repo view --json nameWithOwner --jq .nameWithOwner) == "$repo" ]] || fail "Check repository and authentication"
sha=$(gh api "repos/$repo/commits/main" --jq .sha)
[[ $sha == "$(git rev-parse main)" ]] || fail "Local and hosted main differ"
tag=$(gh api "repos/$repo/git/ref/tags/v0.0.1" --jq .object.sha)
[[ $tag == "$(git rev-parse refs/tags/v0.0.1)" ]] || fail "Release tag mismatch"
result=$(gh api "repos/$repo/actions/workflows/ci.yml/runs?branch=main&event=push&head_sha=$sha&per_page=1" --jq '.workflow_runs[0] | .conclusion // .status // "missing"')
echo "Hosted main $sha CI $result"
[[ $result == success ]] || fail "Check GitHub Actions before proceeding"
