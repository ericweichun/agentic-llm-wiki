---
name: memory-update
description: Promote durable facts, decisions, and context packets into the right memory location.
---

## Procedure

1. State the fact or decision in one sentence, with the source note or canonical page it comes from.
2. Check it against `90_System/Company/MEMORY_PROMOTION_GUIDE.md` and `PROMOTION_POLICY.md`: is it durable, confirmed, and allowed to move to this layer?
3. Pick the location: `09_Memory/Company/` for `core`, `09_Memory/Clients/<ClientKey>/` for a client. Prefer updating an existing packet over creating a new file.
4. Search memory for an entry that says something different. If one exists, replace it and record what changed and why; never keep two versions of the same fact.
5. Add the source to `source_links`, set `last_reviewed` to today, and set `state` to `confirmed` only when a human approved it.
6. Run `./scripts/wiki lint --domain <domain>` and fix what it reports for the files you touched.

## Do Not

- promote client-specific detail into company memory without sanitizing it and getting approval
- promote a single unconfirmed claim
- delete history silently; note the replaced value in the change
