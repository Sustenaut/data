---
date: 2026-11-24
title: Run CI on GitHub's runners once the repository is public
context: [ci, security]
adr: [0016]
plan: []
pr: [30]
decided-by: David
reconstructed: true
---

In the context of David making the repository public, facing fork pull
requests that would run their code on the self-hosted runners, we decided
for GitHub-hosted runners for every job and a protect block with the merge
queue, and neglected keeping self-hosted runners with approval for outside
contributors, to achieve safe CI at no cost, accepting public logs that must
print no secret, not even a name.
