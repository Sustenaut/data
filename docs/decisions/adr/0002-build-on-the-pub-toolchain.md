---
status: accepted
date: 2026-11-22
decision-makers: David
---

# Build on the Sustenaut pub* toolchain

## Context and Problem Statement

data started as an empty repository among some 40 Sustenaut repositories.
Each of those shares its testing, CI, deployment, secrets and agent rules
through a family of packages: pubrules (repository standards and generated
CI), pubtest (Gherkin steps), pubsec (Bitwarden secrets), pubhost (Terraform
and Cloud Run workflows), pubdeploy and pubrel. Should data follow them, or
set up its own?

## Decision Drivers

- One way of working across repositories, for people and for agents.
- A new repository should get working CI on day one.
- Standards should be enforced by checks, not remembered.

## Considered Options

- **A pubrules `service` repository**, with the files pubrules manages.
- A hand-made setup (own workflows, own test layout).

## Decision Outcome

Chosen option: **a pubrules `service` repository**, because it gives the
same rules, checks and agent instructions as every other Sustenaut
repository.

- `pubrules sync` writes and `pubrules sync --check` guards the managed
  files: `AGENTS.md`, `pr.yml`, `main.yml`, `pubrules-ruff.toml`,
  `tests/requirements-pubrules.txt`, `./pubsec`, `./with-secrets`.
- Behaviour is specified as Gherkin scenarios on pubtest's steps, run
  through the `data` command as a person would run it, with fakes for EEX,
  GCS and BigQuery ([ADR 0017](0017-treat-command-line-input-as-untrusted.md)
  covers what the command trusts).
- `ci / passed` is the one required check; it fails when any job does,
  SonarQube Cloud's quality gate included.

### Consequences

- Good: CI, branch protection, Dependabot settings and lint rules arrive by
  bumping pubrules, and stay the same as elsewhere.
- Good (agents): `AGENTS.md` is the same file in every pub* repository, so an
  agent learns one set of rules (ready vs draft PRs, merging main before a
  push, never editing managed files). Repository specifics go in
  [docs/agents.md](../../agents.md).
- Bad: a change to a managed file has to go through pubrules and a release
  first. Workflows this repository needs on its own (deploys, debug markers,
  decisions) are hand-written beside the generated ones.
- Bad: pubrules bugs land here too (pubtest's wheel rename pinned the suite
  to pubtest 0.3.0 for the first two days).

## More Information

[Plan: ingest pipeline design](../plans/2026-11-22-ingest-pipeline-design.md),
section "Testing, CI/CD and deployment: the pub* standards".
