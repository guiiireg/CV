#!/usr/bin/env bash

set -euo pipefail

limit=100

if (( $# == 0 )); then
  stats=$(git diff --cached --numstat)
elif (( $# == 1 )); then
  stats=$(git show --format= --numstat --diff-merges=first-parent "$1" --)
else
  echo "Usage: $0 [commit]" >&2
  exit 2
fi

awk -F '\t' -v limit="$limit" '
  NF >= 2 {
    if ($1 == "-" || $2 == "-") {
      binary = 1
    } else {
      total += $1 + $2
    }
  }

  END {
    printf "Commit size: %d/%d lines\n", total, limit

    if (binary) {
      print "Error: binary changes cannot be measured in lines." > "/dev/stderr"
      exit 1
    }

    if (total > limit) {
      print "Error: commit exceeds the line limit." > "/dev/stderr"
      exit 1
    }
  }
' <<< "$stats"
