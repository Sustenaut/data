---
date: 2026-11-22
title: Keep data's infrastructure in its own stack
context: [infra]
adr: [0008]
plan: [2026-11-22-ingest-pipeline-design]
pr: [7]
decided-by: David
reconstructed: true
---

In the context of shared-infra holding Sustenaut's other services and being
due to break up, facing where data's resources should be defined, we decided
for data's own Terraform in `infra/` with its own state, and neglected
adding them to shared-infra, to achieve a repository that owns its whole
service, accepting that accounts and roles still come from shared-infra and
both repositories change together.
