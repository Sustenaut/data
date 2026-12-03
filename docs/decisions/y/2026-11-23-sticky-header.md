---
date: 2026-11-23
title: Keep the header and filters title in place with a style rule
context: [app]
adr: [0015]
plan: [2026-11-23-go-auctions-app]
pr: [21, 23]
decided-by: David
reconstructed: true
---

In the context of a page whose title, tabs and collapse button scrolled
away, facing no Streamlit setting for it, we decided for a small style rule
on Streamlit's DOM that keeps the masthead, tab bar and side panel header in
place, and neglected leaving it, to achieve navigation that is always in
reach, accepting that a Streamlit upgrade may silently undo it.
