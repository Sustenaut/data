---
date: 2026-11-22
title: Keep SonarQube in the merge gate
context: [ci, security]
adr: [0016]
plan: []
pr: [1]
decided-by: David
reconstructed: true
---

In the context of a private repository whose CI could not start, facing the
agent's proposal to drop the Sonar scan like shared-infra does, we decided
for keeping SonarQube Cloud (David added the token) on the self-hosted
runners, and neglected removing a check, to achieve a security and coverage
gate on every PR, accepting that a failed gate needs a person to read
Sonar's findings.
