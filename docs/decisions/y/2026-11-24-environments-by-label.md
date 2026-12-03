---
date: 2026-11-24
title: Deploy to staging and branch by pull-request label
context: [infra]
adr: [0010]
plan: [2026-11-24-deploy-environments]
pr: [35]
decided-by: David
reconstructed: true
---

In the context of a domain-mapping change that took the site down with
nowhere to send people, facing how to test changes before live, we decided
for `deploy-to-staging` and `deploy-to-branch` labels, each environment with
its own address and certificate, and neglected manual staging deploys, to
achieve tested changes and a fallback address, accepting two more services
to run.
