---
status: accepted
date: 2026-11-22
decision-makers: David
---

# Treat command-line input as untrusted

## Context and Problem Statement

SonarQube Cloud flagged `data run`'s pipeline loader, and later `data
corrections check` and `data output --copy-to`, with the rule "Path
Traversal via faulty LLM-supplied CLI arguments". The `data` command is run
by people, by workflows and by AI agents, and an agent can be steered by
text it read. Should the command trust the paths it is given?

## Decision Drivers

- Agents run this command, with arguments they compose themselves.
- A security rating below A fails `ci / passed`.
- One rule, the same for every path argument.

## Considered Options

- Trust arguments; the caller is responsible.
- **Confine every path argument to the working directory, and to the
  expected file type.**

## Decision Outcome

Chosen option: **confine paths**. The pipeline file must be a `.yaml` inside
the working directory; so must a corrections file; `--copy-to` writes only
under the working directory. A refused path fails with a message saying
why, and each refusal has a scenario.

### Consequences

- Good (agents): an agent that is tricked into a strange path gets a refusal
  instead of reading or overwriting a file outside the repository.
- Good: Sonar's gate is back at A, with no exceptions.
- Bad: a person who wants to copy the database elsewhere copies it in two
  steps.

## More Information

PR #1, #4 and #13; [docs/ingest.md](../../ingest.md).
