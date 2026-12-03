---
date: 2026-11-23
title: Retry passing network errors three times
context: [ingest]
adr: [0004]
plan: []
pr: [6]
decided-by: the agent, after David's local run failed
reconstructed: true
---

In the context of failing loudly, facing eex.com cutting off a PDF mid-
transfer in David's local run, we decided for three tries with backoff on
cut-off transfers, dropped or timed-out connections and 429 or 5xx answers,
and neglected failing on the first error, to achieve runs that don't fail on
the network's noise, accepting a slower failure when eex.com is really down.
