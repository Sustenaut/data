---
date: 2026-11-23
title: Adopt half-made resources instead of replacing them
context: [infra]
adr: [0008]
plan: []
pr: [9, 10, 11]
decided-by: the agent; David asked why not use the label, and accepted
reconstructed: true
---

In the context of applies that created a job, a registry and a schedule but
failed before recording them, facing plans that would delete and recreate
them, we decided for `removed` (destroy = false) and `import` blocks that
adopt what exists, and neglected the `terraform-destroy` label, to achieve
fixes that delete nothing and don't fight deletion protection, accepting
two-step cleanups of the blocks afterwards.
