<!--
Reconstructed on 2026-12-03 from the "Build ingest pipeline for EEX auctions"
project thread (23 Nov 2026), where this plan was agreed in messages rather
than in a document. The requirements are David's words, lightly trimmed; the
proposals are the agent's reply he accepted. Built in PR #13, #14 and #18. Names are today's.
-->

# The GO auctions app: plan

The app lives at [data.sustenaut.eu/go-auctions](https://data.sustenaut.eu/go-auctions).

## Requirements (David)

1. **Price distribution per type of energy generation**, as an overview of
   the population and distribution of prices in that group.
   - Adjustable start and end date, to see how the distribution changes over
     time.
   - A selectable number of aggregation bins, so sparser periods can be
     explored.
   - Each energy type has its own soft colour that intuitively matches it.
   - A legend, and a brief description of what data is shown and how it is
     aggregated.
2. **Prices over time** as auctions happened. Each point is a distribution,
   shown as lowest, highest, p10, p90, median and mean per energy type.
   - Choose which statistics are shown (only mean or median, for example).
   - A hover on each point shows its statistical distribution at that time,
     perhaps with the other energy types.
   - Specifics adjusted in a second round.
3. **Filters** for ranges of auctions and specific auction conditions, where
   any make sense.
4. Access the same as the other services (decided later: team sign-in, not
   IAP; see [ADR 0009](../adr/0009-team-sign-in-and-secrets-outside-git.md)).

## What the data allows

EEX publishes no single bids. Each auction gives, per region and technology
(12 × 4), the volume offered, the volume sold, a volume-weighted average
price and the number of winners. So the population behind a distribution is
the region **segments** across the auctions in the date range, and every
description says so.

## Proposed controls (accepted)

**Distribution**
- Weighting: each segment once, or by MWh sold (default: by MWh, so a tiny
  segment does not count as much as a big one).
- Regions: a multi-select.
- Layout: one panel per technology on a shared price axis, or overlaid.
- A summary under the plot: segments, MWh sold, median and mean per
  technology, and how many segments sold nothing (left out, no price).
- Date by auction date or by production month.

**Prices over time**
- One point per auction and technology, across regions: min, p10, median,
  mean, p90, max; the p10–p90 band is the middle 80%.
- Mean and median weighted by MWh or not.
- Checkboxes for the statistics; the hover shows every statistic, and the
  other technologies.

**Filters**
- Auction range by date or auction number; production year.
- How competitive an auction was: share of the offer sold, number of
  bidders.
- A minimum MWh sold per segment.

**Colours:** wind soft sky blue, solar soft amber, hydro soft teal, thermal
(biomass) soft terracotta.

## Build order

1. App skeleton: Streamlit reading the merged DuckDB file from the store,
   both plots, built against a local copy of the data, with screenshots.
2. Infra: a Cloud Run service with the team's access list, and a deploy
   workflow.
3. Domain: data.sustenaut.eu, with an "Auction results" block on the landing
   page linking to the app.

## Second round (David, after the first deploy)

- A link to the run instead of its number.
- Sustenaut's colours and fonts from the ui and theme packages, or at least
  a dark mode.
- Combine all technologies into one series.
- Upper cutoffs for MWh and bidders, as range sliders.
