---
date: 2026-11-23
title: Build the app's statistics from region segments
context: [app, data-quality]
adr: [0015]
plan: [2026-11-23-go-auctions-app]
pr: [13]
decided-by: David's plots; the agent proposed the weighting
reconstructed: true
---

In the context of EEX publishing one price per auction, region and
technology rather than bids, facing plots of price distributions, we decided
for statistics over segments weighted by MWh sold by default, with every
description saying so, and neglected presenting them as bid distributions,
to achieve honest plots that a small segment can't distort, accepting that
the distributions are narrower than real bids would be.
