---
date: 2026-11-22
title: Write each data note once and copy it, never recompute it
context: [data-quality]
adr: [0006]
plan: [2026-11-22-ingest-pipeline-design]
pr: [1, 5, 7]
decided-by: David
reconstructed: true
---

In the context of notes about the data that both operators (BigQuery) and
readers (the app) see, facing the risk of the two views drifting apart, we
decided for each note written once to its stage's `notes.parquet`, read by a
BigQuery external table and copied into DuckDB's `data_notes`, and neglected
recomputing notes or inserting them twice, to achieve one truth traceable to
the run that found it, accepting that the notes schema is shared by code and
Terraform.
