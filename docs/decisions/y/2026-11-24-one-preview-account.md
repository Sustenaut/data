---
date: 2026-11-24
title: One preview account; staging owns data, branch reads it
context: [infra, security]
adr: [0010]
plan: [2026-11-24-deploy-environments]
pr: [35]
decided-by: David
reconstructed: true
---

In the context of PR deploys to two environments, facing a token that can't
say which label it acts on, we decided for one `data-preview` account that
can't reach live, staging with its own data and job, branch reading
staging's data, and main deploying the pipeline to staging too, and
neglected one account per environment, to achieve the boundary that matters
(no PR touches live) and no stale branch data, accepting that a branch
experiment can overwrite staging.
