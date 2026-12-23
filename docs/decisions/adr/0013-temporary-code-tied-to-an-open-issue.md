---
status: accepted
date: 2026-11-24
decision-makers: David
---

# Temporary code is tied to an open issue

## Context and Problem Statement

A CI-only hang (issue #24) needed temporary code in the test steps to print
stacks when a program outlives its timeout. Debugging aids and workarounds
like this tend to stay forever, especially when agents add them in one
session and nobody remembers them in the next. How do we track debug code
mixed in with source code?

## Decision Drivers

- Temporary code should leave when its reason does, without anyone
  remembering.
- Easy to list everything temporary.
- Works for agents, who don't remember across sessions.

## Considered Options

- TODO comments, flagged by Sonar.
- **A `DEBUG(#N)` marker naming an open issue, and a check that fails while a
  marker names a closed issue or none.**

## Decision Outcome

Chosen option: **`DEBUG(#N)` markers** (David: "it will make our code better
in the long run").

- `bin/check-debug-markers` fails on a marker without an issue number, or
  whose issue is closed; `--list` lists every marker without GitHub.
- The **debug markers** workflow runs on PRs, on main, and when an issue is
  closed, so closing the issue flags the code at once.
- Temporary code goes in its own small function or file where it can, so
  removing it is a deletion.

### Consequences

- Good (agents): an agent can leave temporary code honestly. The marker and
  its issue carry the reason to the next session, and `docs/agents.md` makes
  it a rule.
- Good: the issue says what has to happen before the code can go.
- Bad: a marker can outlive interest in its issue. #24's hang was never
  caught again, so its marker stayed from 2026-11-24 until 2026-12-23, when
  the code was removed and the issue closed.

## More Information

If it proves itself here, the check moves into pubrules for every
repository, the same path as the decision guard.
