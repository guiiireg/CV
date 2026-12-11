#!/usr/bin/env bash

set -euo pipefail
export LC_ALL=C.UTF-8

if (( $# == 0 )); then
  echo "Usage: $0 file.pdf [...]" >&2
  exit 2
fi

status=0
phone_pattern='(^|[^0-9])(0[1-9]([ .-]?[0-9]{2}){4}|\+33[ .-]?[1-9]([ .-]?[0-9]{2}){4})([^0-9]|$)'

check() {
  local label="$1"
  shift

  if "$@"; then
    printf '  OK   %s\n' "$label"
  else
    printf '  FAIL %s\n' "$label"
    status=1
  fi
}

has_phone() {
  grep -Eq "$phone_pattern" <<< "$text"
}

no_phone() {
  ! has_phone
}

no_placeholders() {
  ! grep -Eqi 'TODO|FIXME|Lorem ipsum' <<< "$text"
}

for pdf in "$@"; do
  printf '\n%s\n' "$pdf"

  if ! text=$(pdftotext "$pdf" -) ||
     ! pages=$(pdfinfo "$pdf" | awk '/^Pages:/ {print $2}'); then
    echo "  FAIL Cannot read PDF"
    status=1
    continue
  fi

  check "Single page" test "$pages" = "1"
  check "Extractable text" grep -q '[[:alnum:]]' <<< "$text"

  for section in "Guireg NAEL" "Profil" "Compétences" "Formation" "Expériences professionnelles"; do
    check "Contains $section" grep -Fqi "$section" <<< "$text"
  done

  check "No placeholders" no_placeholders

  if [[ "$pdf" == *-private.pdf ]]; then
    check "Phone number present" has_phone
  else
    check "Phone number absent" no_phone
  fi
done

exit "$status"
