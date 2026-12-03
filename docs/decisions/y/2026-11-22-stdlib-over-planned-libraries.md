---
date: 2026-11-22
title: Use the standard library where the plan named libraries
context: [ingest, process]
adr: [0003]
plan: [2026-11-22-ingest-pipeline-design]
pr: [1, 2, 6]
decided-by: the agent while building; not discussed
tags: [needs-confirmation]
reconstructed: true
---

In the context of a plan that named httpx, selectolax, Typer, fsspec and
Parquet manifests, facing a small pipeline with few needs, we decided for
Python's own urllib, html.parser, argparse and JSON manifests, adding only
pyarrow, PyYAML, openpyxl, DuckDB and google-auth, and neglected the planned
libraries, to achieve a short dependency list that is easy to lock with
hashes, accepting more hand-written code for HTTP and storage.
