---
name: meeting-draft
description: Turn a meeting scaffold into a first-pass maintained meeting note.
---

## Procedure

1. Open the scaffold (`draft_status: "scaffold"`) and the source note listed in its `source_links`.
2. Fill the sections from the source only:
   - Summary: 3–5 lines on what the meeting was for and what moved
   - Decisions: what was decided, by whom if stated
   - Risks: with the owner if stated
   - Open Questions: what is still unresolved, and who is expected to answer
3. Quote the source for anything contentious; mark inferences as inferences.
4. Set `draft_status` to `first_pass` and keep `state: "tentative"` until a participant reviews it.
5. List the canonical pages the decisions and risks should update (for example the project `Risks.md`), and hand them to `wiki-ingest` step 5 for write-back decisions.

## Do Not

- invent attendees, owners, or dates
- turn a discussion into a decision
- update `Risks.md` or project pages directly from an unreviewed draft
