---
status: accepted
date: 2026-11-23
decision-makers: David
---

# The app: segment statistics, in Sustenaut's look

## Context and Problem Statement

The app's job is to help people understand GO auction prices. EEX gives one
volume-weighted price per auction, region and technology, not bids. And the
app is Streamlit, which offers little control over its look. What do the
plots show, and how far do we bend Streamlit to look and behave like a
Sustenaut site?

## Decision Drivers

- Honest statistics: say what a "distribution" is made of.
- Readable in light and dark, with colours that match each technology.
- Controls a reader expects: dates, technologies, regions, ranges.
- Stay within what Streamlit supports where possible.

## Considered Options

- Plain Streamlit defaults.
- A React front end using Sustenaut's ui package.
- **Streamlit, with Sustenaut/theme's tokens and fonts in its config, small
  style rules where Streamlit has no setting, and plots built on region
  segments.**

## Decision Outcome

Chosen option: **Streamlit in Sustenaut's look**.

- Distributions and statistics are over **segments** (region × technology ×
  auction), weighted by MWh sold by default, and each plot's description
  says so. Segments that sold nothing have no price and are counted, not
  plotted.
- Colours: wind soft blue, solar amber, hydro teal, thermal terracotta.
- Theme tokens and Nunito fonts from Sustenaut/theme in
  `.streamlit/config.toml`, light and dark. Dark mode uses forest green
  (#3b8547) instead of the theme's sprout, which glared (2.3:1 contrast with
  white text, now 4.5:1). Light, Dark or System is chosen in Streamlit's
  settings; Streamlit has no API for a toggle on the page.
- The title, tab bar and side panel header stay put while the content
  scrolls, through a style rule on Streamlit's DOM.
- The map of France is drawn from a bundled GeoJSON, because Plotly's geo
  needs a CDN the app shouldn't depend on.
- A combined "all technologies" series, two-ended sliders for bidders and
  segment volume, and a link to the run that built the data.

### Consequences

- Good: the ui package's React components weren't needed; the theme's
  tokens carried over.
- Bad: the sticky header depends on Streamlit's DOM. An upgrade could break
  it; the page then just scrolls as a whole.
- Bad: the theme's dark green is overridden here. If it glares elsewhere,
  the fix belongs in Sustenaut/theme.

## More Information

[Plan: the GO auctions app](../plans/2026-11-23-go-auctions-app.md);
[docs/app.md](../../app.md).
