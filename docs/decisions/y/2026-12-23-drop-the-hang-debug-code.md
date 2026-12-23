---
date: 2026-12-23
title: Drop the debugging code for a CI hang that has not come back
context: [ci, process]
adr: [0013]
decided-by: David
tags: [agent-experience]
---

In the context of the stacks-on-timeout code that issue #24 added to the test
steps, facing 49 passing CI runs and no hang since 2026-11-24, we decided for
removing the code and closing the issue, and neglected keeping both until the
hang is caught, to achieve test steps that run programs through pubtest's own
`run_program`, accepting that a hang which returns shows only a timeout until
issue #24 is reopened and the code is restored from history.
