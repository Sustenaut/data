---
date: 2026-11-24
title: Agents serve the roles and defer their decisions
context: [docs, process]
adr: [0012]
plan: []
pr: [28]
decided-by: David
tags: [agent-experience]
reconstructed: true
---

In the context of AI agents writing most of the code, facing the risk of
agents deciding what belongs to a person, we decided for `docs/agents.md`
naming who owns each folder and what to ask them, with rules to ask before
building, keep PRs small, test first, fail loudly and wait for a person
before irreversible steps, and neglected leaving agents to infer it, to
achieve agents that help each role instead of replacing its judgement,
accepting more questions in chat.
