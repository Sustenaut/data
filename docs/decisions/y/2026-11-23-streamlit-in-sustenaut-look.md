---
date: 2026-11-23
title: Give Streamlit Sustenaut's theme, dark mode included
context: [app]
adr: [0015]
plan: [2026-11-23-go-auctions-app]
pr: [18, 19, 20]
decided-by: David
reconstructed: true
---

In the context of a Streamlit app beside Sustenaut's React sites, facing
David's wish for the ui and theme packages' colours and fonts, we decided
for Sustenaut/theme's tokens and Nunito in `.streamlit/config.toml` for
light and dark, with a forest green in dark mode, and neglected a React
front end, to achieve the family look in a few lines of config, accepting
that the theme switch lives in Streamlit's settings menu.
