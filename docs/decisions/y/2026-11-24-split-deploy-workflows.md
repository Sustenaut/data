---
date: 2026-11-24
title: Each deploy workflow deploys only its own part
context: [infra]
adr: [0011, 0010]
plan: [2026-11-24-deploy-environments]
pr: [37, 39]
decided-by: David
reconstructed: true
---

In the context of deploy app also deploying ingest code to staging, facing a
workflow whose name hid what it did, we decided for deploy app deploying
only the app and deploy ingest pipeline only the pipeline, both asking
`bin/deploy-environments` where a run goes, and neglected one workflow for
both, to achieve names that say everything a workflow does, accepting two
workflows that must agree, which the shared script and its scenarios
guarantee.
