---
date: 2026-12-08
title: Declare the app's team permission in this repository
context: [security, process]
adr: [0009, 0002]
pr: [46]
decided-by: David
---

In the context of the team sign-in that guards data.sustenaut.eu, facing an
access converger in release-state that refuses a permission no repository
declares, we decided for an off-cluster deploy block here whose one
`auth.permissions` need declares the role `data` on the team realm's
sustenaut.eu client, after moving to pubrules 0.55.1, and neglected
declaring it in auth on this site's behalf, to achieve one owner for the
role, the repository whose site asks for it, accepting a larger pull
request for the pubrules move.
