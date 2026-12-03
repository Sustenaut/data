---
date: 2026-12-03
title: Tag Gherkin scenarios with the ADRs they encode
context: [process, ci]
adr: [0001]
plan: [2026-12-03-decision-log]
pr: [45]
decided-by: David asked; the agent recommended ADRs over Y-statements
tags: [agent-experience]
---

In the context of Gherkin scenarios that encode the product's decisions,
facing new decisions that silently contradict tests written for old ones, we
decided for `@adr-NNNN` tags on features and scenarios, checked to name an
ADR that still holds, listed per ADR in the timeline and printed by the
guard for each ADR a new statement links, and neglected tagging tests with
Y-statements (too many, and fixed once written) and failing a PR whose
tagged tests didn't change, to achieve a ready list of tests to review when
a decision moves, accepting tags that a person must keep accurate.
