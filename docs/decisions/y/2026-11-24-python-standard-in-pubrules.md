---
date: 2026-11-24
title: Enforce Python style with Ruff through pubrules
context: [ci, process]
adr: [0014]
plan: [2026-11-24-python-standards-rollout]
pr: [41, 42]
decided-by: David
tags: [agent-experience]
reconstructed: true
---

In the context of Python written by people and agents across many
repositories, facing style that drifts unless a check fails, we decided for
Ruff's lint and formatter with shared rules, a pinned version and one switch
per repository in pubrules, rolled out here first in a format PR and a lint
PR, and neglected pylint, pre-commit hooks and docstring rules, to achieve
the same fast feedback everywhere with CI as the gate, accepting a few
`noqa` lines with reasons.
