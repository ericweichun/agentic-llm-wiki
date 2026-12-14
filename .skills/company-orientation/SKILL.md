---
name: company-orientation
description: Start here when entering the template or routing work safely.
---

## Procedure

1. Read `README.md`, then `90_System/Company/ONBOARDING_AND_ROUTING.md` and `90_System/Company/DATA_CLASSIFICATION.md`.
2. Name the domain of the request: `core` or `client/<ClientKey>`. If the request does not say, ask; do not guess.
3. If the client namespace does not exist yet, run `./scripts/wiki-client-init <ClientKey> --name "<Display Name>"`.
4. Route the request:
   - new material to keep → `wiki-ingest`
   - a question about what we know → `wiki-query`
   - a fact or decision that changed → `memory-update`
   - a meeting scaffold to fill in → `meeting-draft`
   - a health check of the wiki → `llm-wiki`
5. Tell the user which workflow you chose and why, in one line, before you start it.

## Do Not

- read or write outside the named domain
- start editing canonical pages before a source note exists for the claim
- commit material classified above `company_core` to a public fork
