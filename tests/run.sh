#!/usr/bin/env bash
# Regression tests for scripts/wiki. Each test runs in its own scratch copy of the repo.
# Usage: tests/run.sh
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# The template's example pages carry a fixed last_reviewed date, so they age.
# Tests that expect a clean lint pass a huge --stale-days to stay date-independent.
NO_STALE=(--stale-days 1000000)
pass=0 fail=0

scratch() {
  local dir; dir="$(mktemp -d "${TMPDIR:-/tmp}/wiki-test.XXXXXX")"
  rsync -a --exclude='.git' --exclude='tests' "$REPO_ROOT"/ "$dir"/
  printf '%s\n' "$dir"
}

run_test() {
  local name="$1" dir out
  dir="$(scratch)"
  if out="$(cd "$dir" && "$name" 2>&1)"; then
    pass=$((pass + 1)); echo "ok   $name"
  else
    fail=$((fail + 1)); echo "FAIL $name"; printf '%s\n' "$out" | sed 's/^/     /'
  fi
  rm -rf "$dir"
}

expect_fail() { if "$@" >/dev/null 2>&1; then echo "expected failure: $*"; return 1; fi; }

test_template_lints_clean() {
  ./scripts/wiki lint "${NO_STALE[@]}"
}

# Regression: [[...]] inside inline or fenced code is an example, not a link.
test_lint_ignores_wikilinks_in_code() {
  cat > "04_Knowledge/Code Sample.md" <<'MD'
---
title: "Code Sample"
data_domain: "core"
classification: "company_core"
page_type: "knowledge"
state: "confirmed"
source_links: []
---

Write links as `[[Page Name]]`.

```markdown
See [[Another Missing Page]].
```
MD
  ./scripts/wiki lint "${NO_STALE[@]}"
}

test_lint_catches_broken_wikilink() {
  cat > "04_Knowledge/Broken.md" <<'MD'
---
title: "Broken"
data_domain: "core"
classification: "company_core"
page_type: "knowledge"
state: "confirmed"
source_links: []
---

See [[Page That Does Not Exist]].
MD
  local out; out="$(./scripts/wiki lint "${NO_STALE[@]}")" && { echo "lint passed but should fail"; return 1; }
  grep -q 'broken wikilink: \[\[Page That Does Not Exist\]\]' <<<"$out"
}

test_lint_flags_stale_tentative_page() {
  local out; out="$(./scripts/wiki lint --stale-days 0)" && { echo "lint passed but should fail"; return 1; }
  grep -q 'tentative and not reviewed' <<<"$out"
}

test_ingest_escapes_title_and_lints_clean() {
  ./scripts/wiki-client-init ACME --name "Acme Corp" >/dev/null
  printf 'Pricing risk discussed.\n' > sample.txt
  ./scripts/wiki ingest client/ACME 'Pricing: "Q1" review' ./sample.txt >/dev/null
  local note; note="$(ls 07_Sources/clients/ACME/*Pricing*)"
  grep -q '^title: "Pricing: \\"Q1\\" review"$' "$note" || { echo "title not escaped:"; head -3 "$note"; return 1; }
  ./scripts/wiki lint --domain client/ACME "${NO_STALE[@]}"
}

test_ingest_refuses_overwrite() {
  printf 'x\n' > sample.txt
  ./scripts/wiki ingest core "Same Topic" ./sample.txt --date 2026-01-01 >/dev/null
  expect_fail ./scripts/wiki ingest core "Same Topic" ./sample.txt --date 2026-01-01
}

test_ingest_rejects_missing_source_and_bad_date() {
  expect_fail ./scripts/wiki ingest core "Topic" ./no-such-file.txt
  printf 'x\n' > sample.txt
  expect_fail ./scripts/wiki ingest core "Topic" ./sample.txt --date 2026-13-40
}

test_meeting_scaffold_is_flagged_until_filled() {
  printf 'x\n' > sample.txt
  ./scripts/wiki ingest core "Weekly sync" ./sample.txt --meeting >/dev/null
  local out; out="$(./scripts/wiki lint "${NO_STALE[@]}")" && { echo "lint passed but should flag scaffold"; return 1; }
  grep -q 'meeting scaffold never filled in' <<<"$out"
}

test_query_ranks_matching_note_first() {
  ./scripts/wiki-client-init ACME --name "Acme Corp" >/dev/null
  printf 'The renewal depends on the zebrafish integration.\n' > sample.txt
  ./scripts/wiki ingest client/ACME "Renewal call" ./sample.txt >/dev/null
  local first
  first="$(./scripts/wiki query "zebrafish integration" --domain client/ACME | grep -m1 '^- ')"
  grep -q 'Renewal call' <<<"$first" || { echo "top result was: $first"; return 1; }
}

for t in $(declare -F | awk '{print $3}' | grep '^test_'); do run_test "$t"; done
echo
echo "$pass passed, $fail failed"
[[ $fail -eq 0 ]]
