---
date: 2026-11-22
title: Correct EEX's mistakes in a data file with evidence
context: [data-quality]
adr: [0005]
plan: [2026-11-22-ingest-pipeline-design]
pr: [4]
decided-by: David, replacing the agent's proposal
reconstructed: true
---

In the context of EEX's October 2025 file listing a row twice, facing the
agent's proposal of accepted issues kept with region unknown (built on a
wrong guess about the row), we decided for correction rules in
`corrections/eex-french-go-auctions.yaml` with each file's hash and an
excerpt of the rows, failing when a rule is no longer needed, and neglected
fixes in code or skipping the file, to achieve evidence-based fixes we can
send to EEX, accepting a few rows of EEX's data in the repository.
