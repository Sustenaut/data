---
status: accepted
date: 2026-11-22
decision-makers: David
---

# Serve a published DuckDB file; no query server

## Context and Problem Statement

The app needs interactive access to a small dataset (about 4,300 rows, a
1.3 MB DuckDB file) that changes once a month. Where should the app's
queries run?

## Decision Drivers

- Interactive plots need fast reads.
- Cost: this is a proof of concept.
- DuckDB allows one writer; the pipeline must never compete with readers.

## Considered Options

- MotherDuck (hosted DuckDB).
- A separate query server in front of DuckDB.
- **The database stage publishes a versioned file; each app instance reads a
  local, read-only copy.**

## Decision Outcome

Chosen option: **a published file**. David ruled out MotherDuck as too
expensive.

- The database stage builds the file from scratch each run, checks that
  every auction, region and technology appears once, and publishes it under
  a new name before moving `latest.json`. A failed build never replaces the
  published file.
- The app reads the store bucket over its JSON API, caches the file by
  sha256, and looks for a newer one every 10 minutes.
- Apps read views (`auctions`, `auction_technologies`), not raw tables.

### Consequences

- Good: no server to run or pay for; readers never block the writer.
- Good: a developer gets the exact file with `data output … --copy-to` and
  opens it with the DuckDB CLI.
- Bad: it only works while the data is small. A dataset in the gigabytes
  would need a different answer.
- Bad: the app is up to 10 minutes behind a new build.

## More Information

[Plan: ingest pipeline design](../plans/2026-11-22-ingest-pipeline-design.md),
section "Serving DuckDB to Streamlit".
