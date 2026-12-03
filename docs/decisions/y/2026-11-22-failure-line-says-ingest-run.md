---
date: 2026-11-22
title: Generic code says ingest run, with the context to act
context: [ingest]
adr: [0004]
plan: [2026-11-22-ingest-pipeline-design]
pr: [3]
decided-by: David
reconstructed: true
---

In the context of a runner meant to be reused by other pipelines, facing a
failure line that named the project, we decided for "ingest run" in generic
code, with the pipeline, stage position, parser version, failed items, what
didn't run and where the details are, and neglected a terse project-specific
message, to achieve a line that reads on its own in any pipeline, accepting
a longer last line.
