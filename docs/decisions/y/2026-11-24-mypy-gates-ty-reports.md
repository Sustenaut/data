---
date: 2026-11-24
title: Gate on mypy, report with ty, then choose
context: [ci, process]
adr: [0014]
plan: [2026-11-24-python-standards-rollout]
pr: [43]
decided-by: David, on a decision card
tags: [agent-experience]
reconstructed: true
---

In the context of type checking the ingest core, facing mypy's stability
against ty's speed and a pre-1.0 release, we decided for strict mypy as the
gate on `src/ingest/core` and ty reporting on all of `src` without failing,
and neglected picking one now, to achieve a comparison on real PRs before a
checker goes into pubrules, accepting two checkers in `make lint` for a few
weeks.
