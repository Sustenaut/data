---
status: accepted
date: 2026-11-24
decision-makers: David
---

# Deploy environments chosen by pull-request label

## Context and Problem Statement

Changing data.sustenaut.eu's domain mapping took the site down for about 20
minutes while Google issued a new certificate, and there was nowhere else to
send people. Every app change also went straight to live. How do we test a
change before it goes live, and keep a working way in when live is down?

## Decision Drivers

- Test a PR's app, and its pipeline, before merging.
- A fallback address with its own certificate.
- Adding an environment should be one entry, not a project.
- No pull request can touch live.

## Considered Options

- A staging deploy from a branch, by hand.
- **Labels on the PR: `deploy-to-staging`, `deploy-to-branch`; no label
  means live, from main only.**
- One GitHub environment and account per deploy target, with reviewers.

## Decision Outcome

Chosen option: **labels** (David's design).

| Environment | Address | Data |
| --- | --- | --- |
| live | data.sustenaut.eu | its own; deployed from main |
| staging | data-staging.sustenaut.eu | its own store, run log and job; a labelled PR also deploys and runs its ingest code there |
| branch | data-branch.sustenaut.eu | staging's, read only; app only |

- `infra/environments.json` lists the environments and where their data
  comes from; one entry there and one site line in shared-infra's
  `pubrules.json` add an environment.
- PRs deploy as one account, `data-preview`, through a pool that admits only
  this repository's PRs; it reaches no live service or job. Staging's job
  runs PR code as `data-ingest-staging`, which writes only staging's store.
- One preview account, not one per environment (David): a PR's token can't
  say which label it acts on, so separate accounts would be cosmetic without
  GitHub environment protection rules.
- Every pipeline change on main deploys to live **and** staging, so branch
  never shows data from a stale pipeline (David).

### Consequences

- Good: staging is the fallback the runbook sends people to.
- Good: a front-end change is tested on real data without touching it.
- Bad: a branch experiment can overwrite staging's app. If staging becomes
  something to protect, it gets its own account and a required reviewer.
- Bad: two more services and a second store to pay for and keep current.

## More Information

[Plan: deploy environments](../plans/2026-11-24-deploy-environments.md)
(issue #36).
