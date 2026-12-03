---
date: 2026-11-23
title: Scope the Terraform account to data's own resources
context: [infra, security]
adr: [0008]
plan: []
pr: [7]
decided-by: David, in the shared-infra review
reconstructed: true
---

In the context of CI applying data's Terraform, facing the risk that
project-wide roles let it make itself owner, we decided for custom roles
limited by name to data's resources and accounts created by shared-infra,
and neglected predefined admin roles, to achieve a stack that can't reach
anything but its own, accepting a string of failed applies while the missing
grants were found one by one.
