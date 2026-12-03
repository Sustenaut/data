---
status: accepted
date: 2026-11-24
decision-makers: David
---

# Deploys rebuild only what changed

## Context and Problem Statement

Bumping the database parser's version moved its store prefix, and the app
showed "published nothing" until someone ran the pipeline by hand. Should a
deploy run the pipeline, and which workflow deploys what?

## Decision Drivers

- Data follows the code that makes it, with nobody remembering a step.
- Deploys that change nothing should cost nothing.
- A workflow's name should say everything it does.

## Considered Options

- Run the pipeline by hand after a parser bump.
- Run the whole pipeline on every deploy.
- **After a deploy, run `--from auto`, which rebuilds from the first stage
  whose parser version changed, and does nothing otherwise.**

## Decision Outcome

Chosen option: **`--from auto` after each pipeline deploy**. David framed
the trigger as "when the version of the code that performs the ingest
changes", which is exactly what a parser version is.

- **deploy ingest pipeline** builds the image, points the job at it, runs
  `--from auto` and fails if that run fails.
- **deploy app** deploys only the app; **deploy ingest pipeline** deploys
  only the pipeline. Both read the PR's labels through the one script
  `bin/deploy-environments`, so they always agree on where a PR goes. (In
  the first version, deploy app also deployed ingest code; David asked for
  the split because the name didn't say so.)
- Matrix jobs are named "deploy to live", "deploy to staging".
- **run ingest pipeline** reruns the deployed code by hand, with from, to
  and force.

### Consequences

- Good: a no-op deploy's rebuild took 14 seconds.
- Good: deploy and data can no longer drift apart.
- Bad: a slow rebuild (a parse bump re-parses 91 files) makes the deploy
  slow; the job has an 80-minute limit.

## More Information

[docs/operations.md](../../operations.md), "Workflows".
