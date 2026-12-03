---
status: accepted
date: 2026-11-24
decision-makers: David
---

# Documentation by persona, linked to where things change

## Context and Problem Statement

The README had grown into one long page for everyone. Different people (and
agents) come to this repository with different jobs. How should the docs be
organised so each finds what they need?

## Decision Drivers

- A reader should reach their own page in one click.
- Each technical page answers the same questions: how to run it, which
  conventions apply and what enforces them, how to debug it locally and
  deployed, what it depends on and why.
- An agent should know whose decision a question is.

## Considered Options

- One README.
- Docs by topic (architecture, operations, development).
- **A README launchpad to five persona pages.**

## Decision Outcome

Chosen option: **five persona pages** (David's structure):

| Page | For |
| --- | --- |
| [using.md](../../using.md) | the app's users; no technical detail |
| [app.md](../../app.md) | the app developer: the user experience of exploring the data |
| [ingest.md](../../ingest.md) | the ingest developer: data quality and code quality of the pipeline |
| [operations.md](../../operations.md) | operations, opening with the runbook |
| [agents.md](../../agents.md) | LLM agents: meet every persona's rules, defer their decisions to them, ask good questions |

- Every file, workflow, setting and console page the docs name is a link to
  where it is changed. Relative links for files in the repository; no
  line-number anchors, because they break when a file changes.

### Consequences

- Good (agents): `docs/agents.md` gives an agent a table of who owns which
  folder and what to ask them, and a short list of working rules (ask before
  building when a request reads two ways, small separate PRs, tests first,
  fail loudly, never edit pubrules-managed files, say what you verified,
  wait for a person before anything irreversible). An agent reads it after
  `AGENTS.md`.
- Good: links make the docs a place to act from, not only to read.
- Bad: five pages to keep current; a change that touches two roles updates
  two pages.

## More Information

The decision log adds a rule to `docs/agents.md`: a Y-statement with every
pull request ([ADR 0001](0001-record-decisions-as-y-statements.md)).
