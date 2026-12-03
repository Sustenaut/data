---
date: 2026-11-22
title: Share the sustenaut GCP project for now
context: [infra]
adr: [0008]
plan: [2026-11-22-ingest-pipeline-design]
pr: [7]
decided-by: David
reconstructed: true
---

In the context of a proof of concept, facing the choice of a GCP project, we
decided for the existing `sustenaut` project with every resource prefixed
`data-`, and neglected a project of its own, to achieve a quick start with
no new billing setup, accepting that isolation rests on IAM conditions and
naming rather than a project boundary.
