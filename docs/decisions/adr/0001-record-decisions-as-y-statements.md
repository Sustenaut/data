---
status: accepted
date: 2026-12-03
decision-makers: David
---

# Record decisions as Y-statements linked to ADRs and plans

## Context and Problem Statement

The repository was built in twelve days through about 45 pull requests, most
of them written by an AI agent and steered by David in chat. The reasons for
each choice lived in those chats, in PR descriptions and in project memory,
none of which a new engineer (or a new agent session) reads before changing
the code. How do we keep the *why* next to the code, in a form short enough
that people actually write it on every PR?

## Decision Drivers

- Engineers new to the project should be able to read the history of
  choices in one sitting, and discuss them.
- Recording must be cheap enough to do on every PR, or it stops.
- Agents start every session without memory; whatever they need to respect
  a past choice has to be in the repository.
- Big choices need room for their implications; small ones don't.

## Considered Options

- Y-statements alone, in one log file.
- Full ADRs alone, one per decision.
- **Y-statements, each linked to one or more abstract ADRs and to the plans
  written before building.**
- Nothing new: PR descriptions are the record.

## Decision Outcome

Chosen option: **Y-statements linked to ADRs and plans**. Each choice is one
[Y-statement](https://medium.com/olzzio/y-statements-10eb07b5a177) in its own
file under `docs/decisions/y/`. Each links to at least one ADR in
`docs/decisions/adr/` (in the [MADR](https://adr.github.io/madr/) format),
which explains the implications that several choices share, and, where one
exists, to the implementation plan in `docs/decisions/plans/` that came
before the build. `bin/decisions timeline` builds
[TIMELINE.md](../TIMELINE.md) from the files, and CI requires every pull
request to add at least one Y-statement ([0001's guard](#the-ci-guard)).

### Consequences

- Good: the timeline reads in minutes, and each line leads to the deeper
  reasoning when someone wants it.
- Good: one file per statement, so parallel PRs never conflict on the log;
  TIMELINE.md is generated and resolved by regenerating it.
- Good: an agent working on a change can find the ADR it touches and the
  options already rejected, before it proposes one of them again.
- Bad: every PR now needs a few sentences of reasoning, including small ones.
  The guard accepts a short statement; it can't judge whether it is a good
  one. Reviewers do.
- Bad: the backfill (everything before 2026-12-03) was reconstructed from
  chats and PRs after the fact. Where a choice was made by the agent without
  discussion, its statement says so (`decided-by`).

### The CI guard

`.github/workflows/decisions.yml` runs `bin/decisions check` and
`bin/decisions require-new` on every pull request and in the merge queue.
It fails when the PR adds no file under `docs/decisions/y/` (editing an old
one doesn't count), when a statement lacks one of the six Y-statement
parts, links an ADR or plan that doesn't exist, or when TIMELINE.md is out
of step. There are no exemptions: bots' pull requests need a statement too.
It is a hand-written workflow, like debug markers, because pubrules writes
`pr.yml`; the protect block in `pubrules.json` lists its `decisions` check
as required. Once it has proved itself here, it moves into pubrules so
every Sustenaut repository runs it.

### Contexts and tests

Each statement names its areas in a `context:` field, from the list in
[contexts.md](../contexts.md), so the log can be read by area without
relying on wording. Gherkin features and scenarios carry `@adr-NNNN` tags
for the ADRs they encode. The check fails on a tag naming a missing or
retired ADR, the timeline lists each ADR's tests, and the guard prints the
tagged scenarios for every ADR a new statement links. Tests link to ADRs,
not statements: ADRs are few and lasting, statements accumulate. The guard
doesn't fail a PR because tagged tests didn't change; whether they should is
a reviewer's judgement.

## More Information

- Y-statements: Zdun et al., "Sustainable Architectural Design Decisions",
  IEEE Software 2013; [adr.github.io](https://adr.github.io/adr-templates/).
- The plan for this log: [plans/2026-12-03-decision-log.md](../plans/2026-12-03-decision-log.md).
