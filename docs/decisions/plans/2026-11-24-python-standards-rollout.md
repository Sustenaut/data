<!--
The plan as written on 2026-11-24 in the description of Sustenaut/pubrules
#294 (https://github.com/Sustenaut/pubrules/pull/294), after David asked to
"go straight to pubrules with a plan on how to turn it on one repo at a time
starting with this one". Steps 2 to 4 are data PRs #41, #42 and #43.
-->

# Python standards through pubrules: plan

## What

A Python package or a service opts in with one setting in `pubrules.json`:

```json
"ci": {"with": {"lint": "make lint"}}
```

With it:

- **Lint job.** The generated CI gets a `lint` job (`job-python-lint.yml`, check `ci / lint`, part of `ci / passed`). It runs `setup` (default `make venv`) and then the lint command. Ruff's findings show up as annotations on the PR.
- **Shared rules.** `pubrules-ruff.toml` becomes a managed file. It holds Ruff's defaults plus bugbear (`B`), simplify (`SIM`), pyupgrade (`UP`), isort (`I`) and pylint's size limits (`PLR0911/0912/0913/0915`), with line length 120 and Ruff's formatter.
- **Pinned Ruff.** `tests/requirements-pubrules.txt` pins `ruff==0.17.6`, so the rules and the tool move together with pubrules. `sync --check` fails until the lock pins it.
- **pyproject checks.** `sync --check` fails until `pyproject.toml` has `[tool.ruff] extend = "pubrules-ruff.toml"`. It also fails while pyproject loosens the rules (`line-length`, `select`, `ignore`, `extend-ignore`). `lint.extend-select` and `lint.per-file-ignores` are allowed, and so is a single-line `# noqa`.
- **Make targets.** `pubrules-python.mk` gains `make lint` (`ruff check .` then `ruff format --check .`) and `make fmt`. A service writes the same two targets in its own Makefile.

Without a `lint` command nothing changes, so each repository turns it on when it is ready. Node, Rust and content repositories get no lint job: sync refuses `lint` there. The hand-written shared workflows (`python-ci.yml`, `service-ci.yml`) do not get a lint job in this PR.

No pre-commit hooks, no pylint, no docstring rules: CI is the gate. A type checker is a later step (see rollout).

## Rollout, one repository at a time

1. Merge and release this (0.49.0).
2. **Sustenaut/data, format PR.** Bump pubrules, add the `extend` line, and run `ruff format` only. Measured with these rules: 18 of 38 files change. No other changes in that PR.
3. **Sustenaut/data, lint PR.** Fix the findings and set `"lint": "make lint"`. Measured: 18 findings, 3 auto-fixable, and 15 pylint size checks (10 of them too-many-arguments), each fixed or given a `noqa` with a reason.
4. **Type checker on data**, starting with `src/ingest/core/`. mypy finds 2 errors there today. That will be a separate pubrules input once it has proved itself on data.
5. Then the next repository, the same two PRs each time.

## Tests

`make functional`: 1022 passed. New `lint.feature` (15 scenarios), new lint scenarios in `ci.feature`, and the new workflow added to the `workflows.feature` and shipped-list checks.

