---
date: 2026-11-22
title: Re-run stages from a workflow, not a page
context: [ingest, infra]
adr: [0003]
plan: [2026-11-22-ingest-pipeline-design]
pr: [7]
decided-by: David, on the agent's recommendation
reconstructed: true
---

In the context of re-running stages after a parser changes, facing David's
question whether that needs a dedicated page, we decided for a GitHub
Actions workflow with `from`, `to` and `force` inputs, and neglected a page
in the app, to achieve sign-in, an audit trail and logs for free, accepting
that only people with Actions access can start a run.
