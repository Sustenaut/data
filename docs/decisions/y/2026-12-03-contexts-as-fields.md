---
date: 2026-12-03
title: Name each decision's contexts from a fixed list
context: [process, docs]
adr: [0001]
plan: [2026-12-03-decision-log]
pr: [45]
decided-by: David asked; the agent proposed the list
tags: [agent-experience]
---

In the context of a decision log read by area as much as by date, facing
statements whose area could only be found in their wording, we decided for a
required `context:` field naming one or more entries from `contexts.md`,
checked by `bin/decisions` and indexed in the timeline, and neglected free
tags and parsing the "In the context of" sentence, to achieve a log that can
be filtered reliably by people and agents, accepting a list to extend in the
pull request that first needs a new context.
