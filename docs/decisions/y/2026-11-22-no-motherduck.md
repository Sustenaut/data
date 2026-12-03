---
date: 2026-11-22
title: Publish a DuckDB file instead of a query service
context: [app, infra]
adr: [0007]
plan: [2026-11-22-ingest-pipeline-design]
pr: [5, 13]
decided-by: David
reconstructed: true
---

In the context of a 1.3 MB dataset that changes monthly, facing how the app
should query it, we decided for a DuckDB file the pipeline publishes and
each app instance reads locally, and neglected MotherDuck and a separate
query server, to achieve fast reads at no running cost, accepting that this
stops working if the data grows to gigabytes.
