---
date: 2026-11-24
title: Run the pipeline from the first changed stage after each deploy
context: [infra, ingest]
adr: [0011]
plan: []
pr: [23]
decided-by: David
reconstructed: true
---

In the context of a parser bump that left the app with nothing to show until
a manual run, facing when the pipeline should run, we decided for every
pipeline deploy to run `--from auto`, which rebuilds from the first stage
whose parser version changed and otherwise does nothing, and neglected
manual runs and full runs, to achieve data that follows the code
automatically, accepting slower deploys when a big stage changes.
