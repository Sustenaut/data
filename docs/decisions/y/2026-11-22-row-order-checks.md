---
date: 2026-11-22
title: Check every file's 48 segments and their order
context: [data-quality]
adr: [0005]
plan: [2026-11-22-ingest-pipeline-design]
pr: [4]
decided-by: David
reconstructed: true
---

In the context of correction rules that match EEX's rows, facing David's
question whether the row-order check is tested, we decided for a parser
check that every file lists all 48 region and technology pairs in EEX's
usual order, with scenarios and exemption rules, and neglected trusting the
layout, to achieve a loud failure when EEX changes a file's shape, accepting
that a harmless reorder needs a rule.
