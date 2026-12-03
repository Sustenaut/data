---
date: 2026-11-22
title: Fail a stage when any item fails, and publish nothing
context: [ingest, data-quality]
adr: [0004]
plan: [2026-11-22-ingest-pipeline-design]
pr: [3]
decided-by: David
reconstructed: true
---

In the context of an unattended weekly batch job, facing a stage where one
file of many fails, we decided for running every item and then failing the
stage, publishing nothing and keeping the last good data, and neglected
partial stages and skip-with-warning, to achieve an app that is never
silently incomplete, accepting that one bad file blocks the week's update.
