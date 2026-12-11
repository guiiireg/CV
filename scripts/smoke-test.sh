#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

base_url="${1:-http://127.0.0.1:8080}"
base_url="${base_url%/}"
temp_dir=$(mktemp -d)

trap 'rm -rf -- "$temp_dir"' EXIT

fail() {
  echo "FAIL $1" >&2
  exit 1
}

health=$(curl -fsS --max-time 10 "$base_url/health")
[[ "$health" == "ok" ]] || fail "Health endpoint"
echo "OK   Health endpoint"

redirect=$(curl -fsS --max-time 10 -o /dev/null \
  -w '%{http_code} %{redirect_url}' "$base_url/")

expected="302 $base_url/Guireg_NAEL_CV-fullstack.pdf"

[[ "$redirect" == "$expected" ]] || fail "Default redirect"
echo "OK   Default redirect"

tags=$(./scripts/tags.sh)

while IFS= read -r tag; do
  name="Guireg_NAEL_CV-$tag"

  content_type=$(curl -fsS --max-time 10 \
    -o "$temp_dir/$name.pdf" \
    -w '%{content_type}' "$base_url/$name.pdf")

  [[ "$content_type" == "application/pdf" ]] ||
    fail "$name content type"

  echo "OK   $name"

  status=$(curl -sS --max-time 10 -o /dev/null \
    -w '%{http_code}' "$base_url/$name-private.pdf")

  [[ "$status" == "404" ]] || fail "Private PDF exposed"
done <<< "$tags"

status=$(curl -sS --max-time 10 -o /dev/null \
  -w '%{http_code}' "$base_url/private.yaml")

[[ "$status" == "404" ]] || fail "Private data exposed"
echo "OK   No private files exposed"

./scripts/check-ats.sh "$temp_dir"/*.pdf

echo "All smoke tests passed."
