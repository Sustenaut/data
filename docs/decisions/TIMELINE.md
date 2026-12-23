# Decision timeline

<!-- Written by `pubrules decisions timeline` from y/. Don't edit by hand. -->

Every product choice, newest first, as a Y-statement. Each links to the
ADRs that expand on it and the plans it came from. Statements marked
*reconstructed* were written on 2026-12-03 from the pull requests, plans
and chat threads of the time. See [README.md](README.md) for the format.

## 2026-12-23

### [Drop the debugging code for a CI hang that has not come back](y/2026-12-23-drop-the-hang-debug-code.md)

In the context of the stacks-on-timeout code that issue #24 added to the test steps, facing 49 passing CI runs and no hang since 2026-11-24, we decided for removing the code and closing the issue, and neglected keeping both until the hang is caught, to achieve test steps that run programs through pubtest's own `run_program`, accepting that a hang which returns shows only a timeout until issue #24 is reopened and the code is restored from history.

[ADR 0013](adr/0013-temporary-code-tied-to-an-open-issue.md) — decided by David, [ci](#context-ci), [process](#context-process), `agent-experience`

## 2026-12-10

### [Let a pull request that only moves versions pass on one standing statement](y/2026-12-10-dependency-bumps.md)

In the context of the decision guard that every pull request here passes, facing the pub* nightly's pull requests, which only move versions and pins and so could pass only with a statement written for each, we decided for pubrules' guard (`pubrules decisions`), which lets a pull request whose diff is only lockfiles, version and hash lines in pin files, files `pubrules sync` writes the same and `internal` or `security` change rows pass on this standing statement, and moved the log's checks there from `bin/decisions`, and neglected exempting the nightly's bot by author or amending ADR 0001's "no exemptions", to achieve a guard that judges what a change does, not who made it, with version moves recorded once, accepting that one line beyond a version, in any pull request, still needs a statement of its own.

[ADR 0001](adr/0001-record-decisions-as-y-statements.md) · [ADR 0002](adr/0002-build-on-the-pub-toolchain.md) · [#48](https://github.com/Sustenaut/data/pull/48) — decided by David, [ci](#context-ci), [process](#context-process), `agent-experience`, covers dependency-bumps

## 2026-12-08

### [Declare the app's team permission in this repository](y/2026-12-08-declare-the-data-permission.md)

In the context of the team sign-in that guards data.sustenaut.eu, facing an access converger in release-state that refuses a permission no repository declares, we decided for an off-cluster deploy block here whose one `auth.permissions` need declares the role `data` on the team realm's sustenaut.eu client, after moving to pubrules 0.55.1, and neglected declaring it in auth on this site's behalf, to achieve one owner for the role, the repository whose site asks for it, accepting a larger pull request for the pubrules move.

[ADR 0009](adr/0009-team-sign-in-and-secrets-outside-git.md) · [ADR 0002](adr/0002-build-on-the-pub-toolchain.md) · [#46](https://github.com/Sustenaut/data/pull/46) — decided by David, [security](#context-security), [process](#context-process)

## 2026-12-03

### [Record every decision as a Y-statement linked to ADRs](y/2026-12-03-decision-log.md)

In the context of a project built quickly through chats with an agent, facing reasons that lived only in those chats, we decided for a timeline of Y-statements, one file each, linked to MADR-style ADRs and to the plans written before building, and neglected full ADRs per choice or PR descriptions alone, to achieve a history engineers and new agent sessions can read and discuss, accepting that the backfill was reconstructed after the fact and says so.

[ADR 0001](adr/0001-record-decisions-as-y-statements.md) · [plan: The decision log: plan](plans/2026-12-03-decision-log.md) · [#45](https://github.com/Sustenaut/data/pull/45) — decided by David, [process](#context-process), [docs](#context-docs), `agent-experience`

### [Require a new Y-statement on every pull request](y/2026-12-03-decision-guard.md)

In the context of a decision log that is only useful if kept, facing a habit that fades without a check, we decided for a required CI check that fails a pull request adding no valid Y-statement, with no exemptions, built here first and then moved into pubrules for every repository, and neglected a reminder or a PR template, to achieve a reason recorded with every change, accepting a short statement even for small PRs.

[ADR 0001](adr/0001-record-decisions-as-y-statements.md) · [plan: The decision log: plan](plans/2026-12-03-decision-log.md) · [#45](https://github.com/Sustenaut/data/pull/45) — decided by David, [ci](#context-ci), [process](#context-process), `agent-experience`

### [Name each decision's contexts from a fixed list](y/2026-12-03-contexts-as-fields.md)

In the context of a decision log read by area as much as by date, facing statements whose area could only be found in their wording, we decided for a required `context:` field naming one or more entries from `contexts.md`, checked by `bin/decisions` and indexed in the timeline, and neglected free tags and parsing the "In the context of" sentence, to achieve a log that can be filtered reliably by people and agents, accepting a list to extend in the pull request that first needs a new context.

[ADR 0001](adr/0001-record-decisions-as-y-statements.md) · [plan: The decision log: plan](plans/2026-12-03-decision-log.md) · [#45](https://github.com/Sustenaut/data/pull/45) — decided by David asked; the agent proposed the list, [process](#context-process), [docs](#context-docs), `agent-experience`

### [Tag Gherkin scenarios with the ADRs they encode](y/2026-12-03-adr-tags-on-tests.md)

In the context of Gherkin scenarios that encode the product's decisions, facing new decisions that silently contradict tests written for old ones, we decided for `@adr-NNNN` tags on features and scenarios, checked to name an ADR that still holds, listed per ADR in the timeline and printed by the guard for each ADR a new statement links, and neglected tagging tests with Y-statements (too many, and fixed once written) and failing a PR whose tagged tests didn't change, to achieve a ready list of tests to review when a decision moves, accepting tags that a person must keep accurate.

[ADR 0001](adr/0001-record-decisions-as-y-statements.md) · [plan: The decision log: plan](plans/2026-12-03-decision-log.md) · [#45](https://github.com/Sustenaut/data/pull/45) — decided by David asked; the agent recommended ADRs over Y-statements, [process](#context-process), [ci](#context-ci), `agent-experience`

## 2026-12-01

### [Give Terraform only its own two values](y/2026-12-01-ci-values-for-terraform.md)

In the context of CI's Terraform reading the whole Bitwarden project through a repository-wide token, facing a secret any branch's workflow could read, we decided for the `terraform` environment's `PUBSEC_VALUES` holding just data's two values (pubsec `ci-values`), and neglected the broad token, to achieve least privilege for secrets as for IAM, accepting a manual `./pubsec ci-values` when a value changes.

[ADR 0009](adr/0009-team-sign-in-and-secrets-outside-git.md) · [#44](https://github.com/Sustenaut/data/pull/44) — decided by David, [security](#context-security), [infra](#context-infra), *reconstructed*

## 2026-11-24

### [Gate on mypy, report with ty, then choose](y/2026-11-24-mypy-gates-ty-reports.md)

In the context of type checking the ingest core, facing mypy's stability against ty's speed and a pre-1.0 release, we decided for strict mypy as the gate on `src/ingest/core` and ty reporting on all of `src` without failing, and neglected picking one now, to achieve a comparison on real PRs before a checker goes into pubrules, accepting two checkers in `make lint` for a few weeks.

[ADR 0014](adr/0014-python-standards-enforced-by-tools.md) · [plan: Python standards through pubrules: plan](plans/2026-11-24-python-standards-rollout.md) · [#43](https://github.com/Sustenaut/data/pull/43) — decided by David, on a decision card, [ci](#context-ci), [process](#context-process), `agent-experience`, *reconstructed*

### [Enforce Python style with Ruff through pubrules](y/2026-11-24-python-standard-in-pubrules.md)

In the context of Python written by people and agents across many repositories, facing style that drifts unless a check fails, we decided for Ruff's lint and formatter with shared rules, a pinned version and one switch per repository in pubrules, rolled out here first in a format PR and a lint PR, and neglected pylint, pre-commit hooks and docstring rules, to achieve the same fast feedback everywhere with CI as the gate, accepting a few `noqa` lines with reasons.

[ADR 0014](adr/0014-python-standards-enforced-by-tools.md) · [plan: Python standards through pubrules: plan](plans/2026-11-24-python-standards-rollout.md) · [#41](https://github.com/Sustenaut/data/pull/41) · [#42](https://github.com/Sustenaut/data/pull/42) — decided by David, [ci](#context-ci), [process](#context-process), `agent-experience`, *reconstructed*

### [Link every name in the docs to where it is changed](y/2026-11-24-docs-link-to-change.md)

In the context of persona docs that named files, settings and console pages, facing readers who then had to search for them, we decided for a link on every name, relative for files here and without line anchors, and neglected plain names, to achieve docs people and agents can act from, accepting links to check when files move.

[ADR 0012](adr/0012-documentation-by-persona.md) · [#40](https://github.com/Sustenaut/data/pull/40) — decided by David, [docs](#context-docs), `agent-experience`, *reconstructed*

### [Each deploy workflow deploys only its own part](y/2026-11-24-split-deploy-workflows.md)

In the context of deploy app also deploying ingest code to staging, facing a workflow whose name hid what it did, we decided for deploy app deploying only the app and deploy ingest pipeline only the pipeline, both asking `bin/deploy-environments` where a run goes, and neglected one workflow for both, to achieve names that say everything a workflow does, accepting two workflows that must agree, which the shared script and its scenarios guarantee.

[ADR 0011](adr/0011-deploys-rebuild-only-what-changed.md) · [ADR 0010](adr/0010-deploy-environments-by-label.md) · [plan: Deploy environments: live, staging and branch, picked by PR label](plans/2026-11-24-deploy-environments.md) · [#37](https://github.com/Sustenaut/data/pull/37) · [#39](https://github.com/Sustenaut/data/pull/39) — decided by David, [infra](#context-infra), *reconstructed*

### [One preview account; staging owns data, branch reads it](y/2026-11-24-one-preview-account.md)

In the context of PR deploys to two environments, facing a token that can't say which label it acts on, we decided for one `data-preview` account that can't reach live, staging with its own data and job, branch reading staging's data, and main deploying the pipeline to staging too, and neglected one account per environment, to achieve the boundary that matters (no PR touches live) and no stale branch data, accepting that a branch experiment can overwrite staging.

[ADR 0010](adr/0010-deploy-environments-by-label.md) · [plan: Deploy environments: live, staging and branch, picked by PR label](plans/2026-11-24-deploy-environments.md) · [#35](https://github.com/Sustenaut/data/pull/35) — decided by David, [infra](#context-infra), [security](#context-security), *reconstructed*

### [Deploy to staging and branch by pull-request label](y/2026-11-24-environments-by-label.md)

In the context of a domain-mapping change that took the site down with nowhere to send people, facing how to test changes before live, we decided for `deploy-to-staging` and `deploy-to-branch` labels, each environment with its own address and certificate, and neglected manual staging deploys, to achieve tested changes and a fallback address, accepting two more services to run.

[ADR 0010](adr/0010-deploy-environments-by-label.md) · [plan: Deploy environments: live, staging and branch, picked by PR label](plans/2026-11-24-deploy-environments.md) · [#35](https://github.com/Sustenaut/data/pull/35) — decided by David, [infra](#context-infra), *reconstructed*

### [Run CI on GitHub's runners once the repository is public](y/2026-11-24-public-repo-hosted-runners.md)

In the context of David making the repository public, facing fork pull requests that would run their code on the self-hosted runners, we decided for GitHub-hosted runners for every job and a protect block with the merge queue, and neglected keeping self-hosted runners with approval for outside contributors, to achieve safe CI at no cost, accepting public logs that must print no secret, not even a name.

[ADR 0016](adr/0016-ci-runners-sonar-and-pinned-actions.md) · [#30](https://github.com/Sustenaut/data/pull/30) — decided by David, [ci](#context-ci), [security](#context-security), *reconstructed*

### [Write the docs for five personas, one of them an agent](y/2026-11-24-docs-by-persona.md)

In the context of one long README for everyone, facing readers with different jobs, we decided for a README launchpad to five pages (user, app developer, ingest developer, operations, agents) with the same sections for each technical role, and neglected docs by topic, to achieve a page each reader and each agent can start from, accepting five pages to keep current.

[ADR 0012](adr/0012-documentation-by-persona.md) · [#28](https://github.com/Sustenaut/data/pull/28) — decided by David, [docs](#context-docs), `agent-experience`, *reconstructed*

### [Agents serve the roles and defer their decisions](y/2026-11-24-agents-defer-to-roles.md)

In the context of AI agents writing most of the code, facing the risk of agents deciding what belongs to a person, we decided for `docs/agents.md` naming who owns each folder and what to ask them, with rules to ask before building, keep PRs small, test first, fail loudly and wait for a person before irreversible steps, and neglected leaving agents to infer it, to achieve agents that help each role instead of replacing its judgement, accepting more questions in chat.

[ADR 0012](adr/0012-documentation-by-persona.md) · [#28](https://github.com/Sustenaut/data/pull/28) — decided by David, [docs](#context-docs), [process](#context-process), `agent-experience`, *reconstructed*

### [Tie temporary code to an open issue](y/2026-11-24-debug-markers.md)

In the context of debugging aids added to chase a CI hang, facing temporary code that outlives its reason, especially across agent sessions, we decided for `DEBUG(#N)` markers naming an open issue and a check that fails once the issue closes, and neglected TODO comments, to achieve temporary code that leaves when its reason does, accepting a workflow that runs on every closed issue.

[ADR 0013](adr/0013-temporary-code-tied-to-an-open-issue.md) · [#25](https://github.com/Sustenaut/data/pull/25) — decided by David, [ci](#context-ci), [process](#context-process), `agent-experience`, *reconstructed*

### [Run the pipeline from the first changed stage after each deploy](y/2026-11-24-deploy-runs-from-auto.md)

In the context of a parser bump that left the app with nothing to show until a manual run, facing when the pipeline should run, we decided for every pipeline deploy to run `--from auto`, which rebuilds from the first stage whose parser version changed and otherwise does nothing, and neglected manual runs and full runs, to achieve data that follows the code automatically, accepting slower deploys when a big stage changes.

[ADR 0011](adr/0011-deploys-rebuild-only-what-changed.md) · [#23](https://github.com/Sustenaut/data/pull/23) — decided by David, [infra](#context-infra), [ingest](#context-ingest), *reconstructed*

### [Pin every action by commit, defer a mirror](y/2026-11-24-pin-actions-by-commit.md)

In the context of workflows that run code from other repositories, facing tags that can be moved, we decided for pinning every `uses:` to a commit SHA with its tag in a comment, and neglected (for now) a zot mirror with a drift watcher, to achieve exactly the code we reviewed, accepting that a deleted upstream repository would still break us.

[ADR 0016](adr/0016-ci-runners-sonar-and-pinned-actions.md) · [#7](https://github.com/Sustenaut/data/pull/7) — decided by David, [ci](#context-ci), [security](#context-security), *reconstructed*

## 2026-11-23

### [Keep the header and filters title in place with a style rule](y/2026-11-23-sticky-header.md)

In the context of a page whose title, tabs and collapse button scrolled away, facing no Streamlit setting for it, we decided for a small style rule on Streamlit's DOM that keeps the masthead, tab bar and side panel header in place, and neglected leaving it, to achieve navigation that is always in reach, accepting that a Streamlit upgrade may silently undo it.

[ADR 0015](adr/0015-app-ux-segment-statistics-in-sustenaut-style.md) · [plan: The GO auctions app: plan](plans/2026-11-23-go-auctions-app.md) · [#21](https://github.com/Sustenaut/data/pull/21) · [#23](https://github.com/Sustenaut/data/pull/23) — decided by David, [app](#context-app), *reconstructed*

### [Give Streamlit Sustenaut's theme, dark mode included](y/2026-11-23-streamlit-in-sustenaut-look.md)

In the context of a Streamlit app beside Sustenaut's React sites, facing David's wish for the ui and theme packages' colours and fonts, we decided for Sustenaut/theme's tokens and Nunito in `.streamlit/config.toml` for light and dark, with a forest green in dark mode, and neglected a React front end, to achieve the family look in a few lines of config, accepting that the theme switch lives in Streamlit's settings menu.

[ADR 0015](adr/0015-app-ux-segment-statistics-in-sustenaut-style.md) · [plan: The GO auctions app: plan](plans/2026-11-23-go-auctions-app.md) · [#18](https://github.com/Sustenaut/data/pull/18) · [#19](https://github.com/Sustenaut/data/pull/19) · [#20](https://github.com/Sustenaut/data/pull/20) — decided by David, [app](#context-app), *reconstructed*

### [Draw the map from a bundled GeoJSON](y/2026-11-23-map-without-cdn.md)

In the context of a by-region map tab, facing Plotly's geo maps loading their outlines from a CDN, we decided for drawing France's regions from a GeoJSON in the repository, and neglected Plotly's built-in geo, to achieve an app that depends on no third-party host at view time, accepting a file to keep current if regions change.

[ADR 0015](adr/0015-app-ux-segment-statistics-in-sustenaut-style.md) · [plan: The GO auctions app: plan](plans/2026-11-23-go-auctions-app.md) · [#19](https://github.com/Sustenaut/data/pull/19) — decided by the agent, [app](#context-app), *reconstructed*

### [Secrets from Bitwarden, written to Secret Manager write-only](y/2026-11-23-secrets-through-bitwarden.md)

In the context of two sign-in secrets, facing whether to set them by hand or by code, we decided for values in the Bitwarden project `Sustenaut` copied by Terraform through pubsec with write-only arguments, and neglected manual `gcloud` versions and a Bitwarden project of data's own (the free plan allows three), to achieve no value in git, plan or state, accepting that the CI token could read the whole Bitwarden project.

[ADR 0009](adr/0009-team-sign-in-and-secrets-outside-git.md) · [#15](https://github.com/Sustenaut/data/pull/15) · [#16](https://github.com/Sustenaut/data/pull/16) — decided by David, [security](#context-security), [infra](#context-infra), *reconstructed*

### [Sign in with the team realm, not IAP](y/2026-11-23-team-sign-in.md)

In the context of an app for the Sustenaut team only, facing the plan's assumption of IAP while the other Cloud Run site uses auth.sustenaut.eu, we decided for oauth2-proxy beside the app admitting the role `data`, and neglected IAP, to achieve the team's one sign-in and one service for `/` and `/go-auctions` without a load balancer, accepting a hand-run `register- app.py` for every new address.

[ADR 0009](adr/0009-team-sign-in-and-secrets-outside-git.md) · [plan: The GO auctions app: plan](plans/2026-11-23-go-auctions-app.md) · [#14](https://github.com/Sustenaut/data/pull/14) — decided by David, on a decision card, [app](#context-app), [security](#context-security), *reconstructed*

### [Build the app's statistics from region segments](y/2026-11-23-segment-statistics.md)

In the context of EEX publishing one price per auction, region and technology rather than bids, facing plots of price distributions, we decided for statistics over segments weighted by MWh sold by default, with every description saying so, and neglected presenting them as bid distributions, to achieve honest plots that a small segment can't distort, accepting that the distributions are narrower than real bids would be.

[ADR 0015](adr/0015-app-ux-segment-statistics-in-sustenaut-style.md) · [plan: The GO auctions app: plan](plans/2026-11-23-go-auctions-app.md) · [#13](https://github.com/Sustenaut/data/pull/13) — decided by David's plots; the agent proposed the weighting, [app](#context-app), [data-quality](#context-data-quality), *reconstructed*

### [Each run-log row carries its own provenance](y/2026-11-23-run-log-provenance.md)

In the context of a BigQuery run log, facing David's question how a stage run links back to its code, we decided for every row to carry the commit, parser name, version and code hash, config and the GitHub run or Cloud Run execution that started it, with Terraform-managed views and a runbook that links them, and neglected a separate meta table and saved queries, to achieve a join from any row to its code and logs, accepting wide rows.

[ADR 0006](adr/0006-one-origin-for-provenance-and-notes.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#6](https://github.com/Sustenaut/data/pull/6) · [#12](https://github.com/Sustenaut/data/pull/12) — decided by David asked how runs link to code, [ingest](#context-ingest), [infra](#context-infra), *reconstructed*

### [Adopt half-made resources instead of replacing them](y/2026-11-23-adopt-half-made-resources.md)

In the context of applies that created a job, a registry and a schedule but failed before recording them, facing plans that would delete and recreate them, we decided for `removed` (destroy = false) and `import` blocks that adopt what exists, and neglected the `terraform-destroy` label, to achieve fixes that delete nothing and don't fight deletion protection, accepting two-step cleanups of the blocks afterwards.

[ADR 0008](adr/0008-own-infrastructure-with-least-privilege.md) · [#9](https://github.com/Sustenaut/data/pull/9) · [#10](https://github.com/Sustenaut/data/pull/10) · [#11](https://github.com/Sustenaut/data/pull/11) — decided by the agent; David asked why not use the label, and accepted, [infra](#context-infra), *reconstructed*

### [Scope the Terraform account to data's own resources](y/2026-11-23-least-privilege-terraform.md)

In the context of CI applying data's Terraform, facing the risk that project-wide roles let it make itself owner, we decided for custom roles limited by name to data's resources and accounts created by shared-infra, and neglected predefined admin roles, to achieve a stack that can't reach anything but its own, accepting a string of failed applies while the missing grants were found one by one.

[ADR 0008](adr/0008-own-infrastructure-with-least-privilege.md) · [#7](https://github.com/Sustenaut/data/pull/7) — decided by David, in the shared-infra review, [infra](#context-infra), [security](#context-security), *reconstructed*

### [Retry passing network errors three times](y/2026-11-23-retry-transient-errors.md)

In the context of failing loudly, facing eex.com cutting off a PDF mid- transfer in David's local run, we decided for three tries with backoff on cut-off transfers, dropped or timed-out connections and 429 or 5xx answers, and neglected failing on the first error, to achieve runs that don't fail on the network's noise, accepting a slower failure when eex.com is really down.

[ADR 0004](adr/0004-fail-loudly.md) · [#6](https://github.com/Sustenaut/data/pull/6) — decided by the agent, after David's local run failed, [ingest](#context-ingest), *reconstructed*

### [A command that finds a stage's newest output](y/2026-11-23-data-output-command.md)

In the context of a content-addressed store, facing a two-file lookup to find the database, we decided for `data output PIPELINE STAGE [--copy-to FILE]`, and neglected documenting the lookup, to achieve one command for people and agents to get any stage's output, accepting another subcommand to maintain.

[ADR 0003](adr/0003-staged-pipeline-with-versioned-parsers.md) · [#6](https://github.com/Sustenaut/data/pull/6) — decided by David asked for it, [ingest](#context-ingest), `agent-experience`, *reconstructed*

## 2026-11-22

### [Name the product data](y/2026-11-22-name-it-data.md)

In the context of a repository and site that will hold several kinds of data, facing the need for one name used by the code, the cloud and the address, we decided for **data** (data.sustenaut.eu, Sustenaut/data, the `data` command) and neglected a codename, to achieve names that say what things are, accepting that "data" is a broad word that the docs narrow down.

[ADR 0012](adr/0012-documentation-by-persona.md) — decided by David, [process](#context-process), *reconstructed*

### [Publish a DuckDB file instead of a query service](y/2026-11-22-no-motherduck.md)

In the context of a 1.3 MB dataset that changes monthly, facing how the app should query it, we decided for a DuckDB file the pipeline publishes and each app instance reads locally, and neglected MotherDuck and a separate query server, to achieve fast reads at no running cost, accepting that this stops working if the data grows to gigabytes.

[ADR 0007](adr/0007-serve-a-published-duckdb-file.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#5](https://github.com/Sustenaut/data/pull/5) · [#13](https://github.com/Sustenaut/data/pull/13) — decided by David, [app](#context-app), [infra](#context-infra), *reconstructed*

### [Confine the command's paths to the working directory](y/2026-11-22-confine-cli-paths.md)

In the context of a `data` command run by people, workflows and AI agents, facing Sonar's "Path Traversal via faulty LLM-supplied CLI arguments", we decided for refusing any pipeline, corrections or `--copy-to` path outside the working directory or of the wrong type, and neglected trusting the caller, to achieve a command an agent can't be steered into reading or overwriting other files with, accepting an extra copy step for people who want a file elsewhere.

[ADR 0017](adr/0017-treat-command-line-input-as-untrusted.md) · [#1](https://github.com/Sustenaut/data/pull/1) · [#4](https://github.com/Sustenaut/data/pull/4) · [#13](https://github.com/Sustenaut/data/pull/13) — decided by the agent, after Sonar flagged it, [ingest](#context-ingest), [security](#context-security), `agent-experience`, *reconstructed*

### [Share the sustenaut GCP project for now](y/2026-11-22-share-gcp-project.md)

In the context of a proof of concept, facing the choice of a GCP project, we decided for the existing `sustenaut` project with every resource prefixed `data-`, and neglected a project of its own, to achieve a quick start with no new billing setup, accepting that isolation rests on IAM conditions and naming rather than a project boundary.

[ADR 0008](adr/0008-own-infrastructure-with-least-privilege.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#7](https://github.com/Sustenaut/data/pull/7) — decided by David, [infra](#context-infra), *reconstructed*

### [Re-run stages from a workflow, not a page](y/2026-11-22-reruns-by-workflow-dispatch.md)

In the context of re-running stages after a parser changes, facing David's question whether that needs a dedicated page, we decided for a GitHub Actions workflow with `from`, `to` and `force` inputs, and neglected a page in the app, to achieve sign-in, an audit trail and logs for free, accepting that only people with Actions access can start a run.

[ADR 0003](adr/0003-staged-pipeline-with-versioned-parsers.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#7](https://github.com/Sustenaut/data/pull/7) — decided by David, on the agent's recommendation, [ingest](#context-ingest), [infra](#context-infra), *reconstructed*

### [Keep data's infrastructure in its own stack](y/2026-11-22-own-terraform-stack.md)

In the context of shared-infra holding Sustenaut's other services and being due to break up, facing where data's resources should be defined, we decided for data's own Terraform in `infra/` with its own state, and neglected adding them to shared-infra, to achieve a repository that owns its whole service, accepting that accounts and roles still come from shared-infra and both repositories change together.

[ADR 0008](adr/0008-own-infrastructure-with-least-privilege.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#7](https://github.com/Sustenaut/data/pull/7) — decided by David, [infra](#context-infra), *reconstructed*

### [Write each data note once and copy it, never recompute it](y/2026-11-22-notes-one-origin.md)

In the context of notes about the data that both operators (BigQuery) and readers (the app) see, facing the risk of the two views drifting apart, we decided for each note written once to its stage's `notes.parquet`, read by a BigQuery external table and copied into DuckDB's `data_notes`, and neglected recomputing notes or inserting them twice, to achieve one truth traceable to the run that found it, accepting that the notes schema is shared by code and Terraform.

[ADR 0006](adr/0006-one-origin-for-provenance-and-notes.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#1](https://github.com/Sustenaut/data/pull/1) · [#5](https://github.com/Sustenaut/data/pull/5) · [#7](https://github.com/Sustenaut/data/pull/7) — decided by David, [data-quality](#context-data-quality), *reconstructed*

### [Use the standard library where the plan named libraries](y/2026-11-22-stdlib-over-planned-libraries.md)

In the context of a plan that named httpx, selectolax, Typer, fsspec and Parquet manifests, facing a small pipeline with few needs, we decided for Python's own urllib, html.parser, argparse and JSON manifests, adding only pyarrow, PyYAML, openpyxl, DuckDB and google-auth, and neglected the planned libraries, to achieve a short dependency list that is easy to lock with hashes, accepting more hand-written code for HTTP and storage.

[ADR 0003](adr/0003-staged-pipeline-with-versioned-parsers.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#1](https://github.com/Sustenaut/data/pull/1) · [#2](https://github.com/Sustenaut/data/pull/2) · [#6](https://github.com/Sustenaut/data/pull/6) — decided by the agent while building; not discussed, [ingest](#context-ingest), [process](#context-process), `needs-confirmation`, *reconstructed*

### [Check every file's 48 segments and their order](y/2026-11-22-row-order-checks.md)

In the context of correction rules that match EEX's rows, facing David's question whether the row-order check is tested, we decided for a parser check that every file lists all 48 region and technology pairs in EEX's usual order, with scenarios and exemption rules, and neglected trusting the layout, to achieve a loud failure when EEX changes a file's shape, accepting that a harmless reorder needs a rule.

[ADR 0005](adr/0005-correct-source-data-in-a-data-file.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#4](https://github.com/Sustenaut/data/pull/4) — decided by David, [data-quality](#context-data-quality), *reconstructed*

### [Download everything, then select in a stage of its own](y/2026-11-22-download-all-then-select.md)

In the context of an EEX page that links results archives, a monthly copy, a summary workbook and PDFs, facing the question of which files to fetch, we decided for a download stage that stores every linked file and a separate select stage that keeps the GO Global Results files, and neglected filtering while downloading, to achieve a complete raw record and a selection that changes by a version bump, accepting that we store files we never parse.

[ADR 0003](adr/0003-staged-pipeline-with-versioned-parsers.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#3](https://github.com/Sustenaut/data/pull/3) · [#4](https://github.com/Sustenaut/data/pull/4) — decided by David, [ingest](#context-ingest), *reconstructed*

### [Correct EEX's mistakes in a data file with evidence](y/2026-11-22-corrections-as-data.md)

In the context of EEX's October 2025 file listing a row twice, facing the agent's proposal of accepted issues kept with region unknown (built on a wrong guess about the row), we decided for correction rules in `corrections/eex-french-go-auctions.yaml` with each file's hash and an excerpt of the rows, failing when a rule is no longer needed, and neglected fixes in code or skipping the file, to achieve evidence-based fixes we can send to EEX, accepting a few rows of EEX's data in the repository.

[ADR 0005](adr/0005-correct-source-data-in-a-data-file.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#4](https://github.com/Sustenaut/data/pull/4) — decided by David, replacing the agent's proposal, [data-quality](#context-data-quality), *reconstructed*

### [Generic code says ingest run, with the context to act](y/2026-11-22-failure-line-says-ingest-run.md)

In the context of a runner meant to be reused by other pipelines, facing a failure line that named the project, we decided for "ingest run" in generic code, with the pipeline, stage position, parser version, failed items, what didn't run and where the details are, and neglected a terse project-specific message, to achieve a line that reads on its own in any pipeline, accepting a longer last line.

[ADR 0004](adr/0004-fail-loudly.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#3](https://github.com/Sustenaut/data/pull/3) — decided by David, [ingest](#context-ingest), *reconstructed*

### [Fail a stage when any item fails, and publish nothing](y/2026-11-22-fail-loudly.md)

In the context of an unattended weekly batch job, facing a stage where one file of many fails, we decided for running every item and then failing the stage, publishing nothing and keeping the last good data, and neglected partial stages and skip-with-warning, to achieve an app that is never silently incomplete, accepting that one bad file blocks the week's update.

[ADR 0004](adr/0004-fail-loudly.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#3](https://github.com/Sustenaut/data/pull/3) — decided by David, [ingest](#context-ingest), [data-quality](#context-data-quality), *reconstructed*

### [Store outputs once by content hash](y/2026-11-22-content-addressed-store.md)

In the context of a download stage that fetches every file on every run, facing duplicate copies of unchanged files, we decided for storing each output once under its sha256 and keying cache entries by input hashes, and neglected per-run copies, to achieve a store that doesn't grow when nothing changed (29 MB after two live runs), accepting that finding a file means reading manifests, which `data output` later hid.

[ADR 0003](adr/0003-staged-pipeline-with-versioned-parsers.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#3](https://github.com/Sustenaut/data/pull/3) — decided by the agent, in the PR David reviewed, [ingest](#context-ingest), *reconstructed*

### [Ingest in stages with a generic runner and versioned parsers](y/2026-11-22-staged-pipeline.md)

In the context of ingesting EEX's auction files, whose parsers will be wrong and then fixed, facing the need to re-run any stage without redoing the ones before it, we decided for stages that each pair a generic runner with a parser pinned as `NAME@VERSION`, storing every output durably, and neglected a single load script or a workflow engine, to achieve cheap re-runs and outputs traceable to the code that made them, accepting that a forgotten version bump serves stale cached output.

[ADR 0003](adr/0003-staged-pipeline-with-versioned-parsers.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#1](https://github.com/Sustenaut/data/pull/1) — decided by David, [ingest](#context-ingest), *reconstructed*

### [Two note severities: info and warning](y/2026-11-22-severity-info-warning.md)

In the context of notes that describe the data, facing which levels to allow, we decided for `info` and `warning` under the field name `severity`, and neglected log levels such as `debug` and `error`, to achieve a clear rule (an error fails the item, debug output doesn't belong in data), accepting that the word overlaps with log severities.

[ADR 0006](adr/0006-one-origin-for-provenance-and-notes.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#1](https://github.com/Sustenaut/data/pull/1) — decided by the agent; David questioned the name and accepted it, [data-quality](#context-data-quality), *reconstructed*

### [Keep SonarQube in the merge gate](y/2026-11-22-keep-sonar.md)

In the context of a private repository whose CI could not start, facing the agent's proposal to drop the Sonar scan like shared-infra does, we decided for keeping SonarQube Cloud (David added the token) on the self-hosted runners, and neglected removing a check, to achieve a security and coverage gate on every PR, accepting that a failed gate needs a person to read Sonar's findings.

[ADR 0016](adr/0016-ci-runners-sonar-and-pinned-actions.md) · [#1](https://github.com/Sustenaut/data/pull/1) — decided by David, [ci](#context-ci), [security](#context-security), *reconstructed*

### [Build on the pub* toolchain](y/2026-11-22-build-on-pub-toolchain.md)

In the context of a new repository among Sustenaut's pub* repositories, facing the need for tests, CI, deploys and agent rules from day one, we decided for a pubrules `service` repository with Gherkin scenarios on pubtest and generated CI, and neglected a hand-made setup, to achieve the same rules and the same `AGENTS.md` for people and agents in every repository, accepting that managed files change only through a pubrules release.

[ADR 0002](adr/0002-build-on-the-pub-toolchain.md) · [plan: GO auctions ingest pipeline design](plans/2026-11-22-ingest-pipeline-design.md) · [#1](https://github.com/Sustenaut/data/pull/1) — decided by David, [ci](#context-ci), [process](#context-process), `agent-experience`, *reconstructed*

## By context

<a id="context-ingest"></a>
### ingest

The pipeline's stages, runner, parsers and the `data` command.

- 2026-11-22 [Confine the command's paths to the working directory](y/2026-11-22-confine-cli-paths.md)
- 2026-11-22 [Store outputs once by content hash](y/2026-11-22-content-addressed-store.md)
- 2026-11-22 [Download everything, then select in a stage of its own](y/2026-11-22-download-all-then-select.md)
- 2026-11-22 [Fail a stage when any item fails, and publish nothing](y/2026-11-22-fail-loudly.md)
- 2026-11-22 [Generic code says ingest run, with the context to act](y/2026-11-22-failure-line-says-ingest-run.md)
- 2026-11-22 [Re-run stages from a workflow, not a page](y/2026-11-22-reruns-by-workflow-dispatch.md)
- 2026-11-22 [Ingest in stages with a generic runner and versioned parsers](y/2026-11-22-staged-pipeline.md)
- 2026-11-22 [Use the standard library where the plan named libraries](y/2026-11-22-stdlib-over-planned-libraries.md)
- 2026-11-23 [A command that finds a stage's newest output](y/2026-11-23-data-output-command.md)
- 2026-11-23 [Retry passing network errors three times](y/2026-11-23-retry-transient-errors.md)
- 2026-11-23 [Each run-log row carries its own provenance](y/2026-11-23-run-log-provenance.md)
- 2026-11-24 [Run the pipeline from the first changed stage after each deploy](y/2026-11-24-deploy-runs-from-auto.md)

<a id="context-data-quality"></a>
### data-quality

What the data means, its checks, corrections and notes.

- 2026-11-22 [Correct EEX's mistakes in a data file with evidence](y/2026-11-22-corrections-as-data.md)
- 2026-11-22 [Fail a stage when any item fails, and publish nothing](y/2026-11-22-fail-loudly.md)
- 2026-11-22 [Write each data note once and copy it, never recompute it](y/2026-11-22-notes-one-origin.md)
- 2026-11-22 [Check every file's 48 segments and their order](y/2026-11-22-row-order-checks.md)
- 2026-11-22 [Two note severities: info and warning](y/2026-11-22-severity-info-warning.md)
- 2026-11-23 [Build the app's statistics from region segments](y/2026-11-23-segment-statistics.md)

<a id="context-app"></a>
### app

The Streamlit app and how people explore the data.

- 2026-11-22 [Publish a DuckDB file instead of a query service](y/2026-11-22-no-motherduck.md)
- 2026-11-23 [Draw the map from a bundled GeoJSON](y/2026-11-23-map-without-cdn.md)
- 2026-11-23 [Build the app's statistics from region segments](y/2026-11-23-segment-statistics.md)
- 2026-11-23 [Keep the header and filters title in place with a style rule](y/2026-11-23-sticky-header.md)
- 2026-11-23 [Give Streamlit Sustenaut's theme, dark mode included](y/2026-11-23-streamlit-in-sustenaut-look.md)
- 2026-11-23 [Sign in with the team realm, not IAP](y/2026-11-23-team-sign-in.md)

<a id="context-infra"></a>
### infra

Google Cloud resources, Terraform, and the deploys.

- 2026-11-22 [Publish a DuckDB file instead of a query service](y/2026-11-22-no-motherduck.md)
- 2026-11-22 [Keep data's infrastructure in its own stack](y/2026-11-22-own-terraform-stack.md)
- 2026-11-22 [Re-run stages from a workflow, not a page](y/2026-11-22-reruns-by-workflow-dispatch.md)
- 2026-11-22 [Share the sustenaut GCP project for now](y/2026-11-22-share-gcp-project.md)
- 2026-11-23 [Adopt half-made resources instead of replacing them](y/2026-11-23-adopt-half-made-resources.md)
- 2026-11-23 [Scope the Terraform account to data's own resources](y/2026-11-23-least-privilege-terraform.md)
- 2026-11-23 [Each run-log row carries its own provenance](y/2026-11-23-run-log-provenance.md)
- 2026-11-23 [Secrets from Bitwarden, written to Secret Manager write-only](y/2026-11-23-secrets-through-bitwarden.md)
- 2026-11-24 [Run the pipeline from the first changed stage after each deploy](y/2026-11-24-deploy-runs-from-auto.md)
- 2026-11-24 [Deploy to staging and branch by pull-request label](y/2026-11-24-environments-by-label.md)
- 2026-11-24 [One preview account; staging owns data, branch reads it](y/2026-11-24-one-preview-account.md)
- 2026-11-24 [Each deploy workflow deploys only its own part](y/2026-11-24-split-deploy-workflows.md)
- 2026-12-01 [Give Terraform only its own two values](y/2026-12-01-ci-values-for-terraform.md)

<a id="context-security"></a>
### security

Access, secrets, and what untrusted input can reach.

- 2026-11-22 [Confine the command's paths to the working directory](y/2026-11-22-confine-cli-paths.md)
- 2026-11-22 [Keep SonarQube in the merge gate](y/2026-11-22-keep-sonar.md)
- 2026-11-23 [Scope the Terraform account to data's own resources](y/2026-11-23-least-privilege-terraform.md)
- 2026-11-23 [Secrets from Bitwarden, written to Secret Manager write-only](y/2026-11-23-secrets-through-bitwarden.md)
- 2026-11-23 [Sign in with the team realm, not IAP](y/2026-11-23-team-sign-in.md)
- 2026-11-24 [One preview account; staging owns data, branch reads it](y/2026-11-24-one-preview-account.md)
- 2026-11-24 [Pin every action by commit, defer a mirror](y/2026-11-24-pin-actions-by-commit.md)
- 2026-11-24 [Run CI on GitHub's runners once the repository is public](y/2026-11-24-public-repo-hosted-runners.md)
- 2026-12-01 [Give Terraform only its own two values](y/2026-12-01-ci-values-for-terraform.md)
- 2026-12-08 [Declare the app's team permission in this repository](y/2026-12-08-declare-the-data-permission.md)

<a id="context-ci"></a>
### ci

The checks every pull request runs, and the runners.

- 2026-11-22 [Build on the pub* toolchain](y/2026-11-22-build-on-pub-toolchain.md)
- 2026-11-22 [Keep SonarQube in the merge gate](y/2026-11-22-keep-sonar.md)
- 2026-11-24 [Tie temporary code to an open issue](y/2026-11-24-debug-markers.md)
- 2026-11-24 [Gate on mypy, report with ty, then choose](y/2026-11-24-mypy-gates-ty-reports.md)
- 2026-11-24 [Pin every action by commit, defer a mirror](y/2026-11-24-pin-actions-by-commit.md)
- 2026-11-24 [Run CI on GitHub's runners once the repository is public](y/2026-11-24-public-repo-hosted-runners.md)
- 2026-11-24 [Enforce Python style with Ruff through pubrules](y/2026-11-24-python-standard-in-pubrules.md)
- 2026-12-03 [Tag Gherkin scenarios with the ADRs they encode](y/2026-12-03-adr-tags-on-tests.md)
- 2026-12-03 [Require a new Y-statement on every pull request](y/2026-12-03-decision-guard.md)
- 2026-12-10 [Let a pull request that only moves versions pass on one standing statement](y/2026-12-10-dependency-bumps.md)
- 2026-12-23 [Drop the debugging code for a CI hang that has not come back](y/2026-12-23-drop-the-hang-debug-code.md)

<a id="context-docs"></a>
### docs

The documentation and who it is written for.

- 2026-11-24 [Agents serve the roles and defer their decisions](y/2026-11-24-agents-defer-to-roles.md)
- 2026-11-24 [Write the docs for five personas, one of them an agent](y/2026-11-24-docs-by-persona.md)
- 2026-11-24 [Link every name in the docs to where it is changed](y/2026-11-24-docs-link-to-change.md)
- 2026-12-03 [Name each decision's contexts from a fixed list](y/2026-12-03-contexts-as-fields.md)
- 2026-12-03 [Record every decision as a Y-statement linked to ADRs](y/2026-12-03-decision-log.md)

<a id="context-process"></a>
### process

How the team and its agents work: tooling, conventions, this log.

- 2026-11-22 [Build on the pub* toolchain](y/2026-11-22-build-on-pub-toolchain.md)
- 2026-11-22 [Name the product data](y/2026-11-22-name-it-data.md)
- 2026-11-22 [Use the standard library where the plan named libraries](y/2026-11-22-stdlib-over-planned-libraries.md)
- 2026-11-24 [Agents serve the roles and defer their decisions](y/2026-11-24-agents-defer-to-roles.md)
- 2026-11-24 [Tie temporary code to an open issue](y/2026-11-24-debug-markers.md)
- 2026-11-24 [Gate on mypy, report with ty, then choose](y/2026-11-24-mypy-gates-ty-reports.md)
- 2026-11-24 [Enforce Python style with Ruff through pubrules](y/2026-11-24-python-standard-in-pubrules.md)
- 2026-12-03 [Tag Gherkin scenarios with the ADRs they encode](y/2026-12-03-adr-tags-on-tests.md)
- 2026-12-03 [Name each decision's contexts from a fixed list](y/2026-12-03-contexts-as-fields.md)
- 2026-12-03 [Require a new Y-statement on every pull request](y/2026-12-03-decision-guard.md)
- 2026-12-03 [Record every decision as a Y-statement linked to ADRs](y/2026-12-03-decision-log.md)
- 2026-12-08 [Declare the app's team permission in this repository](y/2026-12-08-declare-the-data-permission.md)
- 2026-12-10 [Let a pull request that only moves versions pass on one standing statement](y/2026-12-10-dependency-bumps.md)
- 2026-12-23 [Drop the debugging code for a CI hang that has not come back](y/2026-12-23-drop-the-hang-debug-code.md)

## By ADR

- [ADR 0001: Record decisions as Y-statements linked to ADRs and plans](adr/0001-record-decisions-as-y-statements.md)
  - 2026-12-03 [Tag Gherkin scenarios with the ADRs they encode](y/2026-12-03-adr-tags-on-tests.md)
  - 2026-12-03 [Name each decision's contexts from a fixed list](y/2026-12-03-contexts-as-fields.md)
  - 2026-12-03 [Require a new Y-statement on every pull request](y/2026-12-03-decision-guard.md)
  - 2026-12-03 [Record every decision as a Y-statement linked to ADRs](y/2026-12-03-decision-log.md)
  - 2026-12-10 [Let a pull request that only moves versions pass on one standing statement](y/2026-12-10-dependency-bumps.md)
- [ADR 0002: Build on the Sustenaut pub* toolchain](adr/0002-build-on-the-pub-toolchain.md)
  - 2026-11-22 [Build on the pub* toolchain](y/2026-11-22-build-on-pub-toolchain.md)
  - 2026-12-08 [Declare the app's team permission in this repository](y/2026-12-08-declare-the-data-permission.md)
  - 2026-12-10 [Let a pull request that only moves versions pass on one standing statement](y/2026-12-10-dependency-bumps.md)
- [ADR 0003: A staged ingest pipeline: generic runner, versioned parsers, stored outputs](adr/0003-staged-pipeline-with-versioned-parsers.md)
  - 2026-11-22 [Store outputs once by content hash](y/2026-11-22-content-addressed-store.md)
  - 2026-11-22 [Download everything, then select in a stage of its own](y/2026-11-22-download-all-then-select.md)
  - 2026-11-22 [Re-run stages from a workflow, not a page](y/2026-11-22-reruns-by-workflow-dispatch.md)
  - 2026-11-22 [Ingest in stages with a generic runner and versioned parsers](y/2026-11-22-staged-pipeline.md)
  - 2026-11-22 [Use the standard library where the plan named libraries](y/2026-11-22-stdlib-over-planned-libraries.md)
  - 2026-11-23 [A command that finds a stage's newest output](y/2026-11-23-data-output-command.md)
  - *Tested by* [database.feature](../../tests/features/database.feature) (10 scenarios), [discover.feature](../../tests/features/discover.feature) (4 scenarios), [download.feature](../../tests/features/download.feature) (7 scenarios), [parse.feature](../../tests/features/parse.feature) (16 scenarios), [runner.feature](../../tests/features/runner.feature) (16 scenarios), [select.feature](../../tests/features/select.feature) (3 scenarios)
- [ADR 0004: Fail loudly; retry only what passes](adr/0004-fail-loudly.md)
  - 2026-11-22 [Fail a stage when any item fails, and publish nothing](y/2026-11-22-fail-loudly.md)
  - 2026-11-22 [Generic code says ingest run, with the context to act](y/2026-11-22-failure-line-says-ingest-run.md)
  - 2026-11-23 [Retry passing network errors three times](y/2026-11-23-retry-transient-errors.md)
  - *Tested by* [app.feature](../../tests/features/app.feature) (1 scenario), [database.feature](../../tests/features/database.feature) (1 scenario), [discover.feature](../../tests/features/discover.feature) (4 scenarios), [download.feature](../../tests/features/download.feature) (7 scenarios), [parse.feature](../../tests/features/parse.feature) (1 scenario), [runner.feature](../../tests/features/runner.feature) (16 scenarios)
- [ADR 0005: Correct source data in a reviewed data file, not in code](adr/0005-correct-source-data-in-a-data-file.md)
  - 2026-11-22 [Correct EEX's mistakes in a data file with evidence](y/2026-11-22-corrections-as-data.md)
  - 2026-11-22 [Check every file's 48 segments and their order](y/2026-11-22-row-order-checks.md)
  - *Tested by* [parse.feature](../../tests/features/parse.feature) (16 scenarios)
- [ADR 0006: One origin for run provenance and data notes](adr/0006-one-origin-for-provenance-and-notes.md)
  - 2026-11-22 [Write each data note once and copy it, never recompute it](y/2026-11-22-notes-one-origin.md)
  - 2026-11-22 [Two note severities: info and warning](y/2026-11-22-severity-info-warning.md)
  - 2026-11-23 [Each run-log row carries its own provenance](y/2026-11-23-run-log-provenance.md)
  - *Tested by* [app.feature](../../tests/features/app.feature) (1 scenario), [database.feature](../../tests/features/database.feature) (2 scenarios), [run_log.feature](../../tests/features/run_log.feature) (10 scenarios), [runner.feature](../../tests/features/runner.feature) (1 scenario)
- [ADR 0007: Serve a published DuckDB file; no query server](adr/0007-serve-a-published-duckdb-file.md)
  - 2026-11-22 [Publish a DuckDB file instead of a query service](y/2026-11-22-no-motherduck.md)
  - *Tested by* [app.feature](../../tests/features/app.feature) (18 scenarios), [database.feature](../../tests/features/database.feature) (10 scenarios)
- [ADR 0008: An infrastructure stack of its own, with least privilege](adr/0008-own-infrastructure-with-least-privilege.md)
  - 2026-11-22 [Keep data's infrastructure in its own stack](y/2026-11-22-own-terraform-stack.md)
  - 2026-11-22 [Share the sustenaut GCP project for now](y/2026-11-22-share-gcp-project.md)
  - 2026-11-23 [Adopt half-made resources instead of replacing them](y/2026-11-23-adopt-half-made-resources.md)
  - 2026-11-23 [Scope the Terraform account to data's own resources](y/2026-11-23-least-privilege-terraform.md)
- [ADR 0009: Team sign-in, and secrets that never touch git](adr/0009-team-sign-in-and-secrets-outside-git.md)
  - 2026-11-23 [Secrets from Bitwarden, written to Secret Manager write-only](y/2026-11-23-secrets-through-bitwarden.md)
  - 2026-11-23 [Sign in with the team realm, not IAP](y/2026-11-23-team-sign-in.md)
  - 2026-12-01 [Give Terraform only its own two values](y/2026-12-01-ci-values-for-terraform.md)
  - 2026-12-08 [Declare the app's team permission in this repository](y/2026-12-08-declare-the-data-permission.md)
- [ADR 0010: Deploy environments chosen by pull-request label](adr/0010-deploy-environments-by-label.md)
  - 2026-11-24 [Deploy to staging and branch by pull-request label](y/2026-11-24-environments-by-label.md)
  - 2026-11-24 [One preview account; staging owns data, branch reads it](y/2026-11-24-one-preview-account.md)
  - 2026-11-24 [Each deploy workflow deploys only its own part](y/2026-11-24-split-deploy-workflows.md)
  - *Tested by* [deploy_environments.feature](../../tests/features/deploy_environments.feature) (3 scenarios)
- [ADR 0011: Deploys rebuild only what changed](adr/0011-deploys-rebuild-only-what-changed.md)
  - 2026-11-24 [Run the pipeline from the first changed stage after each deploy](y/2026-11-24-deploy-runs-from-auto.md)
  - 2026-11-24 [Each deploy workflow deploys only its own part](y/2026-11-24-split-deploy-workflows.md)
  - *Tested by* [runner.feature](../../tests/features/runner.feature) (2 scenarios)
- [ADR 0012: Documentation by persona, linked to where things change](adr/0012-documentation-by-persona.md)
  - 2026-11-22 [Name the product data](y/2026-11-22-name-it-data.md)
  - 2026-11-24 [Agents serve the roles and defer their decisions](y/2026-11-24-agents-defer-to-roles.md)
  - 2026-11-24 [Write the docs for five personas, one of them an agent](y/2026-11-24-docs-by-persona.md)
  - 2026-11-24 [Link every name in the docs to where it is changed](y/2026-11-24-docs-link-to-change.md)
- [ADR 0013: Temporary code is tied to an open issue](adr/0013-temporary-code-tied-to-an-open-issue.md)
  - 2026-11-24 [Tie temporary code to an open issue](y/2026-11-24-debug-markers.md)
  - 2026-12-23 [Drop the debugging code for a CI hang that has not come back](y/2026-12-23-drop-the-hang-debug-code.md)
- [ADR 0014: Python standards enforced by tools, shared through pubrules](adr/0014-python-standards-enforced-by-tools.md)
  - 2026-11-24 [Gate on mypy, report with ty, then choose](y/2026-11-24-mypy-gates-ty-reports.md)
  - 2026-11-24 [Enforce Python style with Ruff through pubrules](y/2026-11-24-python-standard-in-pubrules.md)
- [ADR 0015: The app: segment statistics, in Sustenaut's look](adr/0015-app-ux-segment-statistics-in-sustenaut-style.md)
  - 2026-11-23 [Draw the map from a bundled GeoJSON](y/2026-11-23-map-without-cdn.md)
  - 2026-11-23 [Build the app's statistics from region segments](y/2026-11-23-segment-statistics.md)
  - 2026-11-23 [Keep the header and filters title in place with a style rule](y/2026-11-23-sticky-header.md)
  - 2026-11-23 [Give Streamlit Sustenaut's theme, dark mode included](y/2026-11-23-streamlit-in-sustenaut-look.md)
  - *Tested by* [app.feature](../../tests/features/app.feature) (18 scenarios)
- [ADR 0016: CI: hosted runners, SonarQube kept, actions pinned by commit](adr/0016-ci-runners-sonar-and-pinned-actions.md)
  - 2026-11-22 [Keep SonarQube in the merge gate](y/2026-11-22-keep-sonar.md)
  - 2026-11-24 [Pin every action by commit, defer a mirror](y/2026-11-24-pin-actions-by-commit.md)
  - 2026-11-24 [Run CI on GitHub's runners once the repository is public](y/2026-11-24-public-repo-hosted-runners.md)
- [ADR 0017: Treat command-line input as untrusted](adr/0017-treat-command-line-input-as-untrusted.md)
  - 2026-11-22 [Confine the command's paths to the working directory](y/2026-11-22-confine-cli-paths.md)
  - *Tested by* [download.feature](../../tests/features/download.feature) (1 scenario), [parse.feature](../../tests/features/parse.feature) (1 scenario), [runner.feature](../../tests/features/runner.feature) (1 scenario)
