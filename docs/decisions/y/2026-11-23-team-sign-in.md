---
date: 2026-11-23
title: Sign in with the team realm, not IAP
context: [app, security]
adr: [0009]
plan: [2026-11-23-go-auctions-app]
pr: [14]
decided-by: David, on a decision card
reconstructed: true
---

In the context of an app for the Sustenaut team only, facing the plan's
assumption of IAP while the other Cloud Run site uses auth.sustenaut.eu, we
decided for oauth2-proxy beside the app admitting the role `data`, and
neglected IAP, to achieve the team's one sign-in and one service for `/` and
`/go-auctions` without a load balancer, accepting a hand-run `register-
app.py` for every new address.
