---
date: 2026-12-03
title: Require a new Y-statement on every pull request
context: [ci, process]
adr: [0001]
plan: [2026-12-03-decision-log]
pr: [45]
decided-by: David
tags: [agent-experience]
---

In the context of a decision log that is only useful if kept, facing a habit
that fades without a check, we decided for a required CI check that fails a
pull request adding no valid Y-statement, with no exemptions, built here
first and then moved into pubrules for every repository, and neglected a
reminder or a PR template, to achieve a reason recorded with every change,
accepting a short statement even for small PRs.
