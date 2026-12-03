---
date: 2026-11-24
title: Pin every action by commit, defer a mirror
context: [ci, security]
adr: [0016]
plan: []
pr: [7]
decided-by: David
reconstructed: true
---

In the context of workflows that run code from other repositories, facing
tags that can be moved, we decided for pinning every `uses:` to a commit SHA
with its tag in a comment, and neglected (for now) a zot mirror with a drift
watcher, to achieve exactly the code we reviewed, accepting that a deleted
upstream repository would still break us.
