# Query And Ingest

```bash
./scripts/wiki-client-init <ClientKey> [--name "Client Display Name"]
./scripts/wiki ingest <domain> "<topic>" [source_file] [--classification CLASS] [--date YYYY-MM-DD] [--meeting]
./scripts/wiki query "<question>" [--domain DOMAIN] [--date YYYY-MM-DD]
```

Allowed domains are `core` and `client/<ClientKey>`.

Ingest creates a source note, an activity-log entry, optional meeting scaffold, and a write-back decision.

Query returns a domain-scoped answer, citations, an activity-log entry, and a write-back decision.

Write-back decisions: `stay raw only`, `update canonical wiki`, `promote to memory`.
