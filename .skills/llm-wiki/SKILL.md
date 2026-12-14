---
name: llm-wiki
description: Run a wiki health check (lint) and route the fixes; entry point for ingest and query when the task spans several notes.
---

## Procedure

1. Run `./scripts/wiki lint [--domain <domain>] [--stale-days N]`. It checks structure: frontmatter keys, `source_links` targets, broken wikilinks, stale tentative pages, and unfilled meeting scaffolds.
2. Group the findings by page and fix the mechanical ones (missing keys, broken links) directly.
3. For stale pages, read the page and its sources, then either confirm it (update `last_reviewed`) or list what needs a new source.
4. The script cannot find contradictions. Read the pages that cover the same subject (client home, project home, risks, memory packet) and list any two statements that disagree, with both paths.
5. Check promotion gaps by hand: decisions in meeting notes that never reached memory or the project page.
6. Report: fixed, needs a human decision, needs a new source. Route the rest to `wiki-ingest`, `memory-update`, or `meeting-draft`.

## Do Not

- resolve a contradiction by picking a side without a source
- bulk-update `last_reviewed` without reading the pages
