---
date: 2026-12-10
title: Let a pull request that only moves versions pass on one standing statement
context: [ci, process]
adr: [0001, 0002]
pr: [48]
decided-by: David
covers: [dependency-bumps]
tags: [agent-experience]
---

In the context of the decision guard that every pull request here passes,
facing the pub* nightly's pull requests, which only move versions and pins
and so could pass only with a statement written for each, we decided for
pubrules' guard (`pubrules decisions`), which lets a pull request whose diff
is only lockfiles, version and hash lines in pin files, files `pubrules
sync` writes the same and `internal` or `security` change rows pass on this
standing statement, and moved the log's checks there from `bin/decisions`,
and neglected exempting the nightly's bot by author or amending ADR 0001's
"no exemptions", to achieve a guard that judges what a change does, not who
made it, with version moves recorded once, accepting that one line beyond a
version, in any pull request, still needs a statement of its own.
