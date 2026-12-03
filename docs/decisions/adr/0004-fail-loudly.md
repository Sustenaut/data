---
status: accepted
date: 2026-11-22
decision-makers: David
---

# Fail loudly; retry only what passes

## Context and Problem Statement

The ingest runs as an unattended weekly batch job. When one file in a stage
fails, should the stage carry on with the rest and publish what it has, or
stop?

## Decision Drivers

- Nobody watches a batch job; a quiet partial result goes unnoticed.
- The app must never show data with a silent hole in it.
- One run should still report every broken file, not one per run.
- Passing network errors from eex.com shouldn't wake anyone.

## Considered Options

- Partial stages: publish what succeeded, mark the stage `partial`.
- Skip a broken item with a warning note in the app.
- **Fail the stage when any item fails, after running all items; publish
  nothing.**

## Decision Outcome

Chosen option: **fail the stage**, David's call on 2026-11-22 ("I would
prefer if it fails loudly because this will be running in a batch job").

- Every item still runs, so one run lists every failure.
- A failed stage publishes nothing; later stages don't run and the last
  good output stays published. Exit code 1 fails the Cloud Run execution,
  which runs with `max_retries = 0`.
- The last line names the pipeline, the stage and its position, the parser
  and version, up to five failed items, what didn't run, that the last good
  data is still in place, and where the run was started.
- Generic code says "ingest run", never a project name, so it reads right
  when another pipeline uses it.
- The one exception is the network: a cut-off transfer, a dropped or timed
  out connection, or a 429 or 5xx answer is tried three times (1 s, then
  2 s) before the item fails.

### Consequences

- Good: the app is either current or exactly last week's data, never half.
- Good: the failure line answers "is the app showing bad data?" without
  opening the run log.
- Bad: one EEX mistake blocks the whole week's data until it is corrected,
  which is why corrections have their own fast path
  ([ADR 0005](0005-correct-source-data-in-a-data-file.md)).
- Bad: a flaky source beyond three tries fails the run; someone re-runs it.

## More Information

[runbook](../../runbook.md) covers reading a failed run.
