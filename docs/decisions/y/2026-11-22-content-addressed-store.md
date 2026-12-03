---
date: 2026-11-22
title: Store outputs once by content hash
context: [ingest]
adr: [0003]
plan: [2026-11-22-ingest-pipeline-design]
pr: [3]
decided-by: the agent, in the PR David reviewed
reconstructed: true
---

In the context of a download stage that fetches every file on every run,
facing duplicate copies of unchanged files, we decided for storing each
output once under its sha256 and keying cache entries by input hashes, and
neglected per-run copies, to achieve a store that doesn't grow when nothing
changed (29 MB after two live runs), accepting that finding a file means
reading manifests, which `data output` later hid.
