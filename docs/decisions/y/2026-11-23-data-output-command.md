---
date: 2026-11-23
title: A command that finds a stage's newest output
context: [ingest]
adr: [0003]
plan: []
pr: [6]
decided-by: David asked for it
tags: [agent-experience]
reconstructed: true
---

In the context of a content-addressed store, facing a two-file lookup to
find the database, we decided for `data output PIPELINE STAGE [--copy-to
FILE]`, and neglected documenting the lookup, to achieve one command for
people and agents to get any stage's output, accepting another subcommand to
maintain.
