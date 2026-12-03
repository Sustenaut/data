---
date: 2026-11-22
title: Two note severities: info and warning
context: [data-quality]
adr: [0006]
plan: [2026-11-22-ingest-pipeline-design]
pr: [1]
decided-by: the agent; David questioned the name and accepted it
reconstructed: true
---

In the context of notes that describe the data, facing which levels to
allow, we decided for `info` and `warning` under the field name `severity`,
and neglected log levels such as `debug` and `error`, to achieve a clear
rule (an error fails the item, debug output doesn't belong in data),
accepting that the word overlaps with log severities.
