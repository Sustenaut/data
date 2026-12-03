---
date: 2026-11-23
title: Each run-log row carries its own provenance
context: [ingest, infra]
adr: [0006]
plan: [2026-11-22-ingest-pipeline-design]
pr: [6, 12]
decided-by: David asked how runs link to code
reconstructed: true
---

In the context of a BigQuery run log, facing David's question how a stage
run links back to its code, we decided for every row to carry the commit,
parser name, version and code hash, config and the GitHub run or Cloud Run
execution that started it, with Terraform-managed views and a runbook that
links them, and neglected a separate meta table and saved queries, to
achieve a join from any row to its code and logs, accepting wide rows.
