---
date: 2026-11-22
title: Download everything, then select in a stage of its own
context: [ingest]
adr: [0003]
plan: [2026-11-22-ingest-pipeline-design]
pr: [3, 4]
decided-by: David
reconstructed: true
---

In the context of an EEX page that links results archives, a monthly copy, a
summary workbook and PDFs, facing the question of which files to fetch, we
decided for a download stage that stores every linked file and a separate
select stage that keeps the GO Global Results files, and neglected filtering
while downloading, to achieve a complete raw record and a selection that
changes by a version bump, accepting that we store files we never parse.
