---
date: 2026-11-22
title: Ingest in stages with a generic runner and versioned parsers
context: [ingest]
adr: [0003]
plan: [2026-11-22-ingest-pipeline-design]
pr: [1]
decided-by: David
reconstructed: true
---

In the context of ingesting EEX's auction files, whose parsers will be wrong
and then fixed, facing the need to re-run any stage without redoing the ones
before it, we decided for stages that each pair a generic runner with a
parser pinned as `NAME@VERSION`, storing every output durably, and neglected
a single load script or a workflow engine, to achieve cheap re-runs and
outputs traceable to the code that made them, accepting that a forgotten
version bump serves stale cached output.
