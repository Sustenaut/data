---
status: accepted
date: 2026-11-24
decision-makers: David
---

# Python standards enforced by tools, shared through pubrules

## Context and Problem Statement

Code is written by people and by agents in many Sustenaut repositories. A
style guide nobody checks drifts. Which standards should be enforced, by
what, and where should they live?

## Decision Drivers

- A standard stays true only if a check fails CI.
- The same rules in every Python repository.
- Fast and low-noise; no rules that duplicate SonarQube.
- The merge gate must not change from week to week.

## Considered Options

- Ruff, configured in this repository only.
- **Ruff through pubrules: shared rules, a pinned version, one switch per
  repository, rolled out one repository at a time starting with data.**
- pylint, pre-commit hooks, docstring rules (rejected).

For type checking:
- mypy strict as the gate.
- ty (Astral) as the gate.
- **Both: mypy strict gates `src/ingest/core`; ty reports on all of `src`
  without failing, while we compare.**

## Decision Outcome

Chosen options: **Ruff through pubrules**, and **mypy gating with ty
reporting** (David chose to run both).

- `pubrules-ruff.toml` (managed): Ruff's defaults plus bugbear, simplify,
  pyupgrade, isort and pylint's size limits, line length 120, Ruff's
  formatter. `sync --check` fails if `pyproject.toml` loosens it.
- `make lint` runs Ruff check, Ruff format check, mypy, and ty (whose leading
  `-` in the Makefile keeps it from failing). CI's `ci / lint` runs it.
- The rollout was three PRs: format only, lint fixes, type checks, so each
  diff reviews on its own. Findings were fixed by splitting functions; a few
  keyword-only argument lists keep a `noqa: PLR0913` with the reason.
- No pylint, pre-commit or docstring rules: CI is the gate.

### Consequences

- Good (agents): an agent gets the same fast, unambiguous feedback a person
  does, from `make lint`, before it pushes. Conventions that a tool checks
  don't need to be explained in prompts.
- Good: the next repository is one setting and the same three PRs.
- Bad: mypy covers only the core; the parsers and the app follow later.
- Bad: the mypy-or-ty choice is open. The plan is to compare over a few
  weeks of PRs, pick one, and move it into pubrules as a `typecheck` switch.

## More Information

[Plan: Python standards rollout](../plans/2026-11-24-python-standards-rollout.md)
(Sustenaut/pubrules#294).
