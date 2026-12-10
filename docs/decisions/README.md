# Decision log

Why data is built the way it is. Start with **[TIMELINE.md](TIMELINE.md)**:
every product choice as a one-paragraph Y-statement, newest first, each
linked to the ADRs that expand on it and the plans written before building.

| Folder | What is in it |
| --- | --- |
| [`y/`](y/) | one Y-statement per file, `YYYY-MM-DD-slug.md` |
| [`adr/`](adr/) | architecture decision records in [MADR](https://adr.github.io/madr/) form, `NNNN-slug.md`: the context, options and consequences several statements share |
| [`plans/`](plans/) | the implementation plans written before building |
| [`contexts.md`](contexts.md) | the contexts a statement can name: `ingest`, `app`, `infra` and the rest |
| [`TIMELINE.md`](TIMELINE.md) | all statements by date, then by ADR; written by `./pubrules decisions timeline`, never by hand |

Why this format: [ADR 0001](adr/0001-record-decisions-as-y-statements.md).
Statements dated before 2026-12-03 were reconstructed afterwards from pull
requests, plans and chat threads, and are marked so.

## Add a decision with every pull request

CI fails a pull request that adds no file to `y/`, whoever made it. Write
one for the choice your change makes, even a small one. A pull request that
only moves versions (lockfiles, pins, the files `pubrules sync` writes) needs
none: the standing statement
[`2026-12-10-dependency-bumps`](y/2026-12-10-dependency-bumps.md) covers it,
and the check prints why each file passed.

```markdown
---
date: 2026-12-04
title: A short name for the choice
context: [ingest]
adr: [0003]
plan: [2026-11-22-ingest-pipeline-design]
pr: [52]
decided-by: David
tags: [agent-experience]
---

In the context of <where this applies>, facing <the problem or force>,
we decided for <the option chosen> and neglected <the options not chosen>,
to achieve <the benefit>, accepting <the cost or downside>.
```

- `date`, `title`, `context`, `adr` and `decided-by` are required. `date`
  matches the file name.
- `context` lists one or more areas from [`contexts.md`](contexts.md). Add
  a new one there, in the same pull request, if none fits.
- `adr` lists one or more ADR numbers. If no ADR fits, add one to `adr/`
  (copy the shape of an existing one) in the same pull request.
- `plan` lists plans in `plans/` by file name, without `.md`. Optional.
- `pr` is optional: leave it out before the PR has a number.
- `decided-by` names the person who decided. When an agent chose and a
  person accepted, say so.
- `tags: [agent-experience]` marks choices that change how AI agents work
  in this repository.
- The statement needs all six parts, in order: *In the context of*,
  *facing*, *we decided for*, *and neglected*, *to achieve*, *accepting*.

Then run:

```sh
./pubrules decisions timeline    # rewrite TIMELINE.md
./pubrules decisions check       # what CI checks
```

To change a past decision, don't edit its statement: add a new one that
supersedes it, and update the ADR's status.

## Tests that encode a decision

Tag a Gherkin feature, rule or scenario with the ADRs it encodes:

```gherkin
@adr-0003 @adr-0005
Feature: Stage 4, parse: each results file into canonical auction rows

  @adr-0017
  Scenario Outline: A corrections file must be a YAML file inside the working directory
```

A scenario carries its feature's tags. `./pubrules decisions check` fails on a tag
that names no ADR, or an ADR whose status is superseded, deprecated or
rejected: change the test, or retag it with the ADR that replaced it. The
timeline lists each ADR's features under *Tested by*, and the guard prints
the scenarios tagged with each ADR a new statement links, as the tests to
review. `./pubrules decisions tests 0005` lists them; `pytest -m adr-0005` (from
`tests/`) runs them.

Tag with ADRs, not Y-statements: an ADR is the lasting rule a test checks,
while statements pile up and never change.
