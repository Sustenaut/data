---
status: accepted
date: 2026-11-22
decision-makers: David
---

# Correct source data in a reviewed data file, not in code

## Context and Problem Statement

The first full parse failed, as intended, on EEX's October 2025 file: one
region's thermal row appeared twice and another region's hydro row was
missing. Seven 2019 files list rows in another order, and one 2022 auction
is partial. How do we let these files through without weakening the checks
that caught them, and keep the fixes honest?

## Decision Drivers

- Keep failing loudly on anything new.
- A fix must rest on evidence, not a guess (the agent's first guess about
  the duplicate row was wrong).
- The fixes should be something we can send to EEX.
- Notice when EEX fixes a file, so the rule can go.

## Considered Options

- A list of accepted issues in the pipeline file that keeps the row with
  region unknown (the agent's first proposal).
- Fail until EEX fixes the file.
- Leave the whole file out.
- **Correction rules in a plain data file, applied while parsing, each with
  its evidence (David's design).**

## Decision Outcome

Chosen option: **correction rules in `corrections/eex-french-go-auctions.yaml`**.

- Each rule names the file, the kind (`wrong_row`, `missing_row`,
  `row_order`, `partial_auction`), the problem, the evidence and whether EEX
  was told. It is plain YAML, so it can be sent to EEX as it is.
- Rules match rows by content, not position. Each applied rule writes a
  `data_correction` note that the app shows.
- A rule a file no longer needs fails the run, so a fix by EEX is noticed.
- Row rules keep the file's sha256 and an excerpt of the rows as EEX
  published them, so the evidence outlives EEX's file.
  `data corrections check` tests every rule on its excerpt in CI.
- The parser checks that every file lists all 48 region and technology pairs
  in EEX's usual order; `row_order` and `partial_auction` rules exempt a
  known file.

### Consequences

- Good: corrections are reviewed in PRs like code, but read like a report.
- Good: an ingest developer never edits parser code to fix EEX's data.
- Bad: a few rows of EEX's data live in the repository.
- Bad: the order check is strict; a harmless reordering by EEX fails a run
  until a rule exempts it.

## More Information

[docs/ingest.md](../../ingest.md) is the ingest developer's guide to adding
a rule.
