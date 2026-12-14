# Onboarding

This is the canonical human onboarding page for Agentic LLM Wiki Template.

## First 10 Minutes

1. Read `README.md`.
2. Read this page.
3. Read the bootstrap file for your agent: `AGENTS.md`, `CLAUDE.md`, or `GEMINI.md`.
4. Open `.skills/company-orientation/SKILL.md`.
5. Run the smoke test in a temporary scratch copy.
6. Read `docs/query-and-ingest.md` before your first real ingest.

## Smoke Test

```bash
REPO_ROOT="$(pwd)"
TMP_DIR="$(mktemp -d /tmp/agentic-llm-wiki-smoke.XXXXXX)"
rsync -a --exclude='.git' "$REPO_ROOT"/ "$TMP_DIR"/
cd "$TMP_DIR"
printf 'Synthetic kickoff note. Scope is tentative. Main risk is unclear ownership.
' > ./sample.txt
./scripts/wiki-client-init ACME --name "Acme Corp"
./scripts/wiki ingest client/ACME "Kickoff note" ./sample.txt --classification client_confidential --meeting
./scripts/wiki query "What do we know about ACME?" --domain client/ACME
./scripts/wiki lint --domain client/ACME || true
rm -rf "$TMP_DIR"
```

Expected: namespace creation, source note, activity log, meeting scaffold, a ranked list of matching notes with an undecided write-back decision, and a lint report (the new meeting scaffold is flagged until someone fills it in).
