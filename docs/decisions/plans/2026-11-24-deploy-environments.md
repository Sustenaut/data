<!--
The plan as written on 2026-11-24 in issue #36
(https://github.com/Sustenaut/data/issues/36), from David's request in the
project thread. Built in PR #35, #37 and #38 with two changes David made
while it was built: staging owns its data and branch reads staging's, and
the addresses became data-staging and data-branch.sustenaut.eu (one DNS
level).
-->

# Deploy environments: live, staging and branch, picked by PR label

David (2026-11-24): we should have a fallback app that works as expected, and soon a staging app deployed at its own address, so changes can be tested before they go live. deploy app should read the PR's labels to choose where it deploys: `deploy-to-<prefix>`. That gives three environments: live (no label), staging and branch. Adding an environment later, for more branches, should be one step that also makes its DNS records.

Why this came up: replacing data.sustenaut.eu's domain mapping (shared-infra #113) left the site down until Google issued a new certificate. The service's own run.app address can't stand in for it, because auth.sustenaut.eu only accepts redirect addresses on sustenaut.eu (Sustenaut/auth, register-app.py). See the runbook's "The site is down" section (#35).

## Environments

| Label | Address | Service | Deployed when |
| --- | --- | --- | --- |
| none | data.sustenaut.eu | `data-app` | a merge to main, as now |
| `deploy-to-staging` | staging.data.sustenaut.eu | `data-app-staging` | each push to a PR with the label |
| `deploy-to-branch` | branch.data.sustenaut.eu | `data-app-branch` | each push to a PR with the label |

Each environment keeps its own certificate, so it also works as a way in while another environment's domain is down. All of them read the same store, read-only.

## Adding an environment, in one place

- A list, `app_environments = ["staging", "branch"]`, drives the `for_each` over each environment's pieces:
  - data's `infra/app.tf`: the service, its public invoker, the deploy grant and the secret access, sharing the two sign-in secrets.
  - shared-infra: the domain mapping and its DNS records.
- The two stacks don't read each other's state. So either the list lives in shared-infra and data reads it from a shared output or file, or it's in both places and a check fails when they differ. To be decided when this is built.
- Each address's callback, `https://<env>.data.sustenaut.eu/oauth2/callback`, is added to the sustenaut.eu team client with register-app.py. That step is still done by hand on the server.
- `deploy-to-<env>` labels are made for every environment in the list.

## deploy app

- On `pull_request` (labeled or synchronize) from a branch in this repository: for each `deploy-to-<env>` label, build the PR head, run the image checks, and deploy it to `data-app-<env>`.
- PRs from forks never get secrets, so they don't deploy.
- On a merge to main it deploys to live, as now.
- One concurrency group per environment, so two PRs labelled for the same environment queue instead of racing.
