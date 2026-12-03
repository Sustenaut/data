---
status: accepted
date: 2026-11-23
decision-makers: David
---

# Team sign-in, and secrets that never touch git

## Context and Problem Statement

The app is not public: only the Sustenaut team may use it. The design
assumed Google IAP "like the other services", but the other Cloud Run site
(the planning app) actually signs people in through auth.sustenaut.eu with
oauth2-proxy in front. The sign-in needs two secrets. How do people sign in,
and how do the secrets reach Cloud Run?

## Decision Drivers

- The same team list and sign-in as the other sites.
- One service serving `/` and `/go-auctions` on data.sustenaut.eu, without
  a load balancer (IAP on a path would need one).
- No secret value in git, a Terraform plan or state.
- Bitwarden's free plan allows three projects.

## Considered Options

- Google IAP with an access list (the design's assumption).
- **oauth2-proxy beside the app, against auth.sustenaut.eu's team realm,
  admitting the role `data`.**

For secrets:
- Values set by hand with `gcloud secrets versions add`.
- **Values in Bitwarden, copied by Terraform through pubsec into Secret
  Manager with write-only arguments.**

## Decision Outcome

Chosen options: **team sign-in** (David picked it on a decision card) and
**Bitwarden through pubsec** (David: "the pubsec way").

- oauth2-proxy runs as a second container in the Cloud Run service, its
  image copied by digest into data's registry.
- The two values live in the Bitwarden project `Sustenaut` (not a project
  of their own, because of the free plan's limit), under names starting
  `data-`. Terraform writes them with `secret_data_wo`, so no value lands in
  the plan or the state.
- Since 2026-12-01, CI's Terraform gets just those two values from the
  `terraform` environment's `PUBSEC_VALUES` secret (pubsec `ci-values`),
  instead of a `BWS_ACCESS_TOKEN` that could read the whole Bitwarden
  project.

### Consequences

- Good: one sign-in for every Sustenaut site; no load balancer.
- Good: rotating a secret is a change in Bitwarden and an apply.
- Bad: every new address needs its callback registered by hand with
  `register-app.py` on the auth server, and the auth client only accepts
  sustenaut.eu addresses, so a service's run.app address can't stand in
  while a domain's certificate is down.
- Bad: until #44, the token in CI could read every secret in the Bitwarden
  project, and a public repository's logs printed their names (fixed in
  pubsec to print only a count off a terminal).

## More Information

[docs/operations.md](../../operations.md), "Setting it up".
