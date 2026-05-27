# Agentic LLM Wiki - Codex Bootstrap

Read in this order:

1. `README.md`
2. `docs/onboarding.md`
3. `90_System/Company/ONBOARDING_AND_ROUTING.md`
4. `.skills/company-orientation/SKILL.md`

Route work like this:

- new namespace -> `./scripts/wiki-client-init`
- new evidence -> `.skills/wiki-ingest/SKILL.md`
- historical lookup -> `.skills/wiki-query/SKILL.md`
- durable fact or decision changed -> `.skills/memory-update/SKILL.md`
- wiki health check -> `.skills/llm-wiki/SKILL.md`

Key rules:

- compile knowledge; do not just retrieve it
- capture sources before treating anything as maintained truth
- keep citations with every answer
- end every query with a write-back decision
- keep raw confidential sources out of public Git history
