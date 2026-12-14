---
name: wiki-ingest
description: Capture new evidence into the correct source layer and recommend write-back destinations.
---

## Procedure

1. Confirm the domain and the classification (`90_System/Company/DATA_CLASSIFICATION.md`). Default: `company_core` for `core`, `client_confidential` for a client.
2. Run `./scripts/wiki ingest <domain> "<topic>" [source_file] [--meeting]`. Use `--meeting` only for meeting material.
3. Open the new source note and check that the body is the evidence itself, not your summary of it.
4. List the claims in the source that matter, one line each, with the canonical page each one would change. Search with `./scripts/wiki query` to find those pages.
5. For each claim, recommend one write-back decision:
   - `stay raw only`: unconfirmed, one-off, or low value
   - `update canonical wiki`: changes what a maintained page should say
   - `promote to memory`: a durable fact or decision (hand off to `memory-update`)
6. Do not apply the updates yourself unless the user approves; report the list.

## Do Not

- paraphrase the source inside the source note
- mark a claim as confirmed because it appears in one source
- ingest credentials, personal data, or anything the classification guide forbids
