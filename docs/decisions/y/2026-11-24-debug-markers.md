---
date: 2026-11-24
title: Tie temporary code to an open issue
context: [ci, process]
adr: [0013]
plan: []
pr: [25]
decided-by: David
tags: [agent-experience]
reconstructed: true
---

In the context of debugging aids added to chase a CI hang, facing temporary
code that outlives its reason, especially across agent sessions, we decided
for `DEBUG(#N)` markers naming an open issue and a check that fails once the
issue closes, and neglected TODO comments, to achieve temporary code that
leaves when its reason does, accepting a workflow that runs on every closed
issue.
