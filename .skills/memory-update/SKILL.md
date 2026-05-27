---
name: memory-update
description: Promote durable facts, decisions, and context packets into the right memory location.
---

## Procedure

1. Read the relevant docs under `docs/` and `90_System/Company/`.
2. Preserve source traceability.
3. Keep domain scope explicit.
4. End with a write-back decision when the workflow answers or changes knowledge.

## Do Not

- treat raw evidence as canonical truth by default
- search unrelated domain spaces implicitly
- promote private details into reusable knowledge without sanitization
