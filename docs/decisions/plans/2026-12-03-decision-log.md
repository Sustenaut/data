# The decision log: plan

<!-- The proposal David approved in the project thread on 2026-12-03, with
his answers folded in. -->

**Goal.** Engineers (and agent sessions) can read why the product is the way
it is, and every pull request from now on records its own reasons.

## Layout

```
docs/decisions/
  README.md        how the log works, how to add an entry
  TIMELINE.md      every Y-statement by date, written by bin/decisions
  y/               one file per Y-statement: YYYY-MM-DD-slug.md
  adr/             MADR-style ADRs: NNNN-slug.md
  plans/           the markdown plans written before building
bin/decisions                    timeline, check and require-new
.github/workflows/decisions.yml  runs the guard on every PR
```

## Pieces

1. **Y-statement file.** Front matter (date, title, the ADRs and plans it
   links to, PRs, who decided, tags), then the statement: "In the context
   of …, facing …, we decided for … and neglected …, to achieve …,
   accepting …".
2. **ADRs** in [MADR](https://adr.github.io/madr/): context, drivers,
   options, outcome, consequences. Several statements share one ADR.
3. **One file per statement**, so parallel PRs don't conflict; TIMELINE.md
   is generated, and the check fails when it is stale.
4. **The guard** is a hand-written workflow, like debug markers, because
   pubrules writes `pr.yml`. It gets a Gherkin feature like everything else.
   `docs/agents.md` tells agents to add a statement with every PR.
5. **Backfill** of all pull requests, plans, project memory and past
   threads, in the order things happened, including the choices that shape
   how agents work in the repository (tagged `agent-experience`).

## Decisions taken while planning

- **Plans.** The repository held none. The ingest design is exported from
  its Claude Doc; the deploy-environments and Python-standards plans come
  from issue #36 and pubrules #294; the app plan is reconstructed from its
  thread. Each says where it came from.
- **Reconstruction is fine as long as we say it.** Backfilled statements
  carry `reconstructed: true`, and `decided-by` says when the agent chose
  without discussion.
- **No exemptions.** Every pull request, bots included, follows the guard.
  It is built here first and then moved into pubrules for every repository.
- **The rename is left out.** The product's name was an implicit choice
  revisited later; one statement names it data.
- **The pull request goes to Sustenaut/data.**
