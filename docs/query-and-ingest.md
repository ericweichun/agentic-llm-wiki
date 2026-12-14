# Query And Ingest

```bash
./scripts/wiki-client-init <ClientKey> [--name "Client Display Name"]
./scripts/wiki ingest <domain> "<topic>" [source_file] [--classification CLASS] [--date YYYY-MM-DD] [--meeting]
./scripts/wiki query "<question>" [--domain DOMAIN] [--date YYYY-MM-DD] [--limit N]
./scripts/wiki lint [--domain DOMAIN] [--stale-days N]
```

Allowed domains are `core` and `client/<ClientKey>`.

Ingest creates a source note, an activity-log entry, optional meeting scaffold, and a write-back decision.

Query ranks notes in the domain by how many question terms they contain (title and path matches weigh more), prints the top matches, and logs the query. It does not write the answer: the agent reads the matches, answers with citations, then picks the write-back decision (see `.skills/wiki-query`).

Lint checks structure: required frontmatter keys, `source_links` targets, broken `[[wikilinks]]`, tentative pages not reviewed within `--stale-days` (default 90), and meeting scaffolds never filled in. It exits non-zero when it finds issues. It does not detect contradictions between notes.

Write-back decisions: `stay raw only`, `update canonical wiki`, `promote to memory`.
