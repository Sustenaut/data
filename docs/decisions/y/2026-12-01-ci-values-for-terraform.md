---
date: 2026-12-01
title: Give Terraform only its own two values
context: [security, infra]
adr: [0009]
plan: []
pr: [44]
decided-by: David
reconstructed: true
---

In the context of CI's Terraform reading the whole Bitwarden project through
a repository-wide token, facing a secret any branch's workflow could read,
we decided for the `terraform` environment's `PUBSEC_VALUES` holding just
data's two values (pubsec `ci-values`), and neglected the broad token, to
achieve least privilege for secrets as for IAM, accepting a manual `./pubsec
ci-values` when a value changes.
