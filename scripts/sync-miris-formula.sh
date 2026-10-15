#!/usr/bin/env bash
# Point Formula/miris.rb at the commit-tagged miris-cli release that the prd release names.
set -euo pipefail

CLI_REPO="${CLI_REPO:-Miris-Inc/miris-cli}"
FORMULA="${FORMULA:-Formula/miris.rb}"
ASSETS="miris_darwin_arm64.zip miris_darwin_amd64.zip miris_linux_arm64.tar.gz miris_linux_amd64.tar.gz"

fail() {
  echo "::error::$*" >&2
  exit 1
}

output() {
  echo "$1=$2"
  if [ -n "${GITHUB_OUTPUT:-}" ]; then echo "$1=$2" >>"$GITHUB_OUTPUT"; fi
}

prd_json=$(gh api "repos/$CLI_REPO/releases/tags/prd")
title=$(jq -r .name <<<"$prd_json")
[[ $title =~ ^prd\ \(([0-9a-f]{7,40})\)$ ]] || fail "prd release title '$title' does not match 'prd (<sha>)'"
sha=${BASH_REMATCH[1]}
published=$(jq -r .published_at <<<"$prd_json")
# Short hashes do not sort, so brew upgrade needs a version derived from when prd last moved.
new_version=$(jq -rn --arg t "$published" '$t | fromdateiso8601 | strftime("%Y.%m.%d.%H%M")')
old_version=$(sed -nE 's/^  version "([^"]+)"$/\1/p' "$FORMULA")
[ -n "$old_version" ] || fail "no 'version \"...\"' line in $FORMULA"

output sha "$sha"
output version "$new_version"

pinned=$(grep -cF "https://github.com/$CLI_REPO/releases/download/$sha/miris_" "$FORMULA" || true)
if [ "$pinned" -eq 4 ]; then
  echo "$FORMULA already pins $CLI_REPO@$sha (prd)"
  output changed false
  exit 0
fi

same_tag=$(grep -cE "/releases/download/$sha/miris_" "$FORMULA" || true)
if [ "$same_tag" -eq 4 ]; then
  [[ ! $new_version < $old_version ]] || fail "new version $new_version sorts below $old_version"
else
  [[ $new_version > $old_version ]] || fail "new version $new_version does not sort above $old_version"
fi

sha_json=$(gh api "repos/$CLI_REPO/releases/tags/$sha")
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
edited="$tmp/formula.rb"
cp "$FORMULA" "$edited"

for asset in $ASSETS; do
  url="https://github.com/$CLI_REPO/releases/download/$sha/$asset"
  curl -fsSL --retry 3 -o "$tmp/$asset" "$url"
  sum=$(shasum -a 256 "$tmp/$asset" | cut -d' ' -f1)
  # shellcheck disable=SC2016
  digest_select='.assets[] | select(.name == $a) | .digest'
  release_digest=$(jq -r --arg a "$asset" "$digest_select" <<<"$sha_json")
  prd_digest=$(jq -r --arg a "$asset" "$digest_select" <<<"$prd_json")
  [ "$release_digest" = "sha256:$sum" ] || fail "$asset: downloaded sha256 $sum, $sha release says $release_digest"
  [ "$prd_digest" = "sha256:$sum" ] || fail "$asset: $sha release is $sum but prd release says $prd_digest"

  URL="$url" SUM="$sum" ASSET="$asset" perl -0pi -e '
    $n = s{url "[^"]*/\Q$ENV{ASSET}\E"(\s+)sha256 "[0-9a-f]{64}"}{url "$ENV{URL}"$1sha256 "$ENV{SUM}"}g || 0;
    die "expected one url/sha256 pair for $ENV{ASSET}, found $n\n" unless $n == 1;
  ' "$edited"
  echo "$asset $sum"
done

VERSION="$new_version" perl -0pi -e '
  $n = s{^  version "[^"]+"$}{  version "$ENV{VERSION}"}mg || 0;
  die "expected one version line, found $n\n" unless $n == 1;
' "$edited"
cp "$edited" "$FORMULA"

echo "$FORMULA now pins $CLI_REPO@$sha as $new_version (was $old_version)"
output changed true
