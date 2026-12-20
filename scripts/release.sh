#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
fail() { echo "$1" >&2; exit 1; }
version=$(cat VERSION)
n='(0|[1-9][0-9]*)'
[[ $version =~ ^$n\.$n\.$n$ ]] || fail 'Expected stable MAJOR.MINOR.PATCH'
tag=v$version
[[ ${1:-$tag} == "$tag" ]] || fail 'Tag must match VERSION'
[[ -z $(git status --porcelain) ]] || fail 'Commit or move local changes first'
heading=$(awk '/^## [0-9]/{print $2; exit}' CHANGELOG.md)
[[ $heading == "$version" ]] || fail 'First version in CHANGELOG.md must match VERSION'
previous=$(git describe --tags --match 'v[0-9]*' --abbrev=0 HEAD^)
[[ $(printf '%s\n' "$previous" "$tag" | sort -V | tail -1) == "$tag" && $previous != "$tag" ]] || fail 'Version must advance'
if git show-ref --verify --quiet "refs/tags/$tag"; then
    [[ $(git rev-parse "refs/tags/$tag^{commit}") == "$(git rev-parse HEAD)" ]] || fail 'Tag already points elsewhere'
fi
mkdir -p dist
git archive --format=tar --prefix="atlas-$version/" HEAD | gzip -n > "dist/atlas-$version.tar.gz"
git log --no-merges --format='- %s (%h)' "$previous..HEAD" > dist/RELEASE.md
test -s dist/RELEASE.md
cd dist
sha256sum "atlas-$version.tar.gz" RELEASE.md > SHA256SUMS
sha256sum -c SHA256SUMS
