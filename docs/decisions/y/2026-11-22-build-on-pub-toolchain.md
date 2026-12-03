---
date: 2026-11-22
title: Build on the pub* toolchain
context: [ci, process]
adr: [0002]
plan: [2026-11-22-ingest-pipeline-design]
pr: [1]
decided-by: David
tags: [agent-experience]
reconstructed: true
---

In the context of a new repository among Sustenaut's pub* repositories,
facing the need for tests, CI, deploys and agent rules from day one, we
decided for a pubrules `service` repository with Gherkin scenarios on
pubtest and generated CI, and neglected a hand-made setup, to achieve the
same rules and the same `AGENTS.md` for people and agents in every
repository, accepting that managed files change only through a pubrules
release.
