#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

yq -r '(["fullstack"] + (.headline.variants | keys)) | unique | .[]' src/cv.yaml
