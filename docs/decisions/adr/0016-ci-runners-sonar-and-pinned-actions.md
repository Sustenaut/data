---
status: accepted
date: 2026-11-24
decision-makers: David
---

# CI: hosted runners, SonarQube kept, actions pinned by commit

## Context and Problem Statement

CI first ran on the self-hosted `sustenaut-ci` runners, because the
repository was private and the other private repository did the same. Then
David made the repository public. Where should CI run, which checks gate a
merge, and how do we trust the actions a workflow uses?

## Decision Drivers

- A fork's pull request must not run its code on our own runners.
- Keep a security and coverage gate.
- A tag can be moved; a commit can't.

## Considered Options

- Self-hosted runners without Sonar, like shared-infra (the agent's first
  recommendation).
- **Keep Sonar** (David added the token) on self-hosted runners, then, once
  public, **GitHub-hosted runners**, which are free for public repositories.
- A mirror (zot) of everything consumed, with a drift watcher.

## Decision Outcome

Chosen option: **GitHub-hosted runners with Sonar in `ci / passed`, actions
pinned by commit SHA**, and a protect block that turns on the merge queue.

- `pubrules.json`'s protect block: `ci / passed` required, merge queue on,
  no tag ruleset; `pubrules protect` applies it. For a public repository it
  also turns on secret scanning, push protection and Dependabot alerts.
- Every `uses:` names a commit, with the release tag in a comment.
- A mirror of actions and images was discussed and deferred: `uses:` can
  only name a GitHub repository, so a mirror means copies in the Sustenaut
  organisation; worth its own thread across all repositories.

### Consequences

- Good: Sonar caught path-traversal and Terraform findings on four PRs
  ([ADR 0017](0017-treat-command-line-input-as-untrusted.md)).
- Bad: Sonar's findings can't be read from an agent's sandbox, so a failed
  gate needs a person to paste the rule. Its maintenance once failed a PR
  scan for reasons outside the repository.
- Bad: workflow logs are public; nothing secret may be printed, even names.
