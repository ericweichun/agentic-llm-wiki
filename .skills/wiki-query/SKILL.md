---
name: wiki-query
description: Query the allowed domain, preserve citations, and end with a write-back decision.
---

## Procedure

1. Run `./scripts/wiki query "<question>" --domain <domain>`. It ranks notes by keyword hits; it does not answer.
2. Read the top matches in this order: canonical pages (`01`–`05`), then memory (`09_Memory`), then raw sources (`07_Sources`). Rephrase and rerun if nothing relevant comes back.
3. Answer from what you read. Cite every claim with the note path. Mark claims that rest only on raw sources as unconfirmed.
4. Say what the wiki does not know. Do not fill the gap from general knowledge without labeling it.
5. End with exactly one write-back decision and its reason:
   - `stay raw only`: the answer added nothing durable
   - `update canonical wiki`: you found a page that is wrong, stale, or missing → name it
   - `promote to memory`: the answer settled a durable fact or decision → hand off to `memory-update`

## Do Not

- treat raw evidence as canonical truth by default
- search other domains without the user asking
- cite a note you did not open
