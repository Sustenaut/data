---
status: accepted
date: 2026-11-22
decision-makers: David
---

# One origin for run provenance and data notes

## Context and Problem Statement

Two audiences need to know about the data. An operator needs to know what
each run did: which stage, parser version, commit, inputs and outputs, what
failed and why. A reader of the app needs to know what is odd about the
data itself: a gap in EEX's auction numbers, a file left out, a correction
applied. If each side works out its own view, they can disagree. How do we
give both views without drift?

## Decision Drivers

- The reader's notes ship with the exact data version they describe.
- The app needs no BigQuery access.
- A note in the app traces back to the run and the code that found it.
- A run traces to the GitHub run or Cloud Run execution that started it, and
  back.

## Considered Options

- Recompute the notes in the app from the data.
- Write notes to BigQuery and copy them to DuckDB.
- **Write each note once, beside the stage's manifest, and read or copy that
  file everywhere.**

## Decision Outcome

Chosen option: **one origin**. David pushed on this in the design review
("Is there a chance of drift? Can one be derived from the other?").

- The stage that finds an issue writes it to its `notes.parquet`, with a
  stable `note_id`, the `run_id` and the parser version. A note reused
  through the cache keeps its original ids.
- BigQuery's `stage_notes` is an external table over those files: no copy,
  no insert that can fail. The database stage copies the notes behind the
  files it merged into DuckDB's `data_notes`, and `build_info` records the
  run of every input.
- Notes are never recomputed: a note is a fact about one run, made with that
  run's code and inputs.
- Severity is `info` or `warning`. There is no `error` (an error fails the
  item, [ADR 0004](0004-fail-loudly.md)) and no `debug` (it doesn't belong in
  data).
- The run log `pipeline_stage_runs` has a `running` row and a final row per
  stage, append-only, with `code_version`, parser name, version and code
  hash, config, manifests and `trigger_context` (the GitHub run URL or the
  Cloud Run execution).
- Debugging queries are BigQuery views managed by Terraform (`runs`,
  `stage_runs_latest`, `failed_items`), not saved queries, and the
  [runbook](../../runbook.md) links them.

### Consequences

- Good: the banner in the app and the operator's table always agree.
- Good: every run row links to its commit and its workflow run.
- Bad: crashes before the runner starts (an image that won't pull, an
  out-of-memory kill) never reach the run log; the workflow reports them
  from the execution's status instead.
- Bad: the schema lives in one JSON file that both the code and Terraform
  read; changing it is a coordinated change.

## More Information

[Plan: ingest pipeline design](../plans/2026-11-22-ingest-pipeline-design.md),
sections "Data notes travel with the data" and "BigQuery pipeline run log".
