---
date: 2026-11-23
title: Secrets from Bitwarden, written to Secret Manager write-only
context: [security, infra]
adr: [0009]
plan: []
pr: [15, 16]
decided-by: David
reconstructed: true
---

In the context of two sign-in secrets, facing whether to set them by hand or
by code, we decided for values in the Bitwarden project `Sustenaut` copied
by Terraform through pubsec with write-only arguments, and neglected manual
`gcloud` versions and a Bitwarden project of data's own (the free plan
allows three), to achieve no value in git, plan or state, accepting that the
CI token could read the whole Bitwarden project.
