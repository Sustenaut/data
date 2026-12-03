---
date: 2026-11-23
title: Draw the map from a bundled GeoJSON
context: [app]
adr: [0015]
plan: [2026-11-23-go-auctions-app]
pr: [19]
decided-by: the agent
reconstructed: true
---

In the context of a by-region map tab, facing Plotly's geo maps loading
their outlines from a CDN, we decided for drawing France's regions from a
GeoJSON in the repository, and neglected Plotly's built-in geo, to achieve
an app that depends on no third-party host at view time, accepting a file to
keep current if regions change.
