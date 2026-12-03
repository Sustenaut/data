---
status: accepted
date: 2026-11-22
decision-makers: David
---

# A staged ingest pipeline: generic runner, versioned parsers, stored outputs

## Context and Problem Statement

EEX publishes French guarantee-of-origin auction results as zip archives
and workbooks that are re-released under new names, with layouts that
changed over the years. The app needs them parsed, merged and fast to read.
Parsers will be wrong and will be fixed; more providers will follow. How do
we structure the ingest so a fix can be re-run cheaply and every output can
be traced to the code that made it?

## Decision Drivers

- Re-run any stage after changing its parser, without redoing the stages
  before it (David's requirement).
- Every output traceable to its inputs and the parser version that made it.
- Code that isn't specific to EEX is reused for the next provider.
- Runs are cheap when nothing changed.

## Considered Options

- **Stages, each a generic runner plus a named, versioned parser, with each
  stage's output stored durably.**
- One script that downloads and loads everything on each run.
- A workflow engine (Airflow, Dagster) running the same stages.

## Decision Outcome

Chosen option: **the staged runner**. Five stages: discover, download,
select, parse and database. Each pairs the generic
runner (`src/ingest/core`) with a parser registered as `NAME@VERSION` and
pinned in `pipelines/eex-french-go-auctions.yaml`.

- Outputs are stored once by content hash (`objects/<sha[:2]>/<sha256>`);
  an item's cache key is its parser version, input hashes and parameters.
- A version bump moves the stage's store prefix, so old outputs are kept and
  reverting a pin reuses them.
- `--from STAGE`, `--to STAGE`, `--force`, and `--from auto`, which starts at
  the first stage whose pin or inputs changed.
- Download fetches everything; a separate **select** stage picks the GO
  Global Results files, so changing what counts is a version bump of select.
- Re-runs by hand are a `workflow_dispatch` (**run ingest pipeline**), not a
  page of their own.

### Consequences

- Good: a parser fix is a version bump, a PR and a cheap re-run from that
  stage ([ADR 0011](0011-deploys-rebuild-only-what-changed.md) makes the
  re-run automatic).
- Good: a weekly run that finds nothing new costs seconds.
- Good: `data output` finds any stage's newest output, so nobody reads
  manifests by hand.
- Bad: forgetting to bump a version when output changes serves stale
  outputs from the cache. The run log records a hash of each parser's code,
  so an unbumped edit is visible, but nothing fails.
- Bad: a bumped stage publishes nothing under its new prefix until it runs,
  which once left the app showing "published nothing" (#18).

## More Information

[Plan: ingest pipeline design](../plans/2026-11-22-ingest-pipeline-design.md),
sections "Architecture", "The five stages" and "Re-running stages". The
build swapped the plan's Parquet manifests for JSON, and its httpx, Typer and
fsspec for the standard library; see the Y-statement of 2026-11-22 on
dependencies.
