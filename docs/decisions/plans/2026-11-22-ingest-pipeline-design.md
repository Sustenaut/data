<!--
The plan as approved on 2026-11-22, before step 2 was built. Exported on
2026-12-03 from the design doc "Power auctions ingest pipeline design"
(https://claude.ai/artifact/Fw2FEAzxYYpQ8XpqF2LCyE, revision 29), with names
changed to today's (data, GO auctions, the database stage). Otherwise as
written: some choices changed while building, and the decision log
(../TIMELINE.md) says where.
-->

# GO auctions ingest pipeline design

2026-11-22 · @David

## Summary

Build one Python package in the data repo with a generic stage runner and five stages: discover, download, select, parse and database. Each stage pairs that runner with a named, versioned parser. Every stage writes immutable outputs to Google Cloud Storage under a path that includes its parser name and version, so any stage can be re-run from the previous stage's stored output.

- **Storage:** GCS for raw files, Parquet and the published DuckDB file. Local disk works the same way in development through one storage interface.
- **Idempotency:** a sub-stage's output is keyed by its input's content hash plus the parser name and version. If that output already exists, the runner skips it.
- **Run log:** one BigQuery row per stage per run, with each sub-stage as a nested record inside that row.
- **Serving:** the pipeline builds the DuckDB file offline and publishes a new version. Streamlit apps only ever open a read-only copy, so readers never compete with the writer.

The data repo is empty apart from a README. Its testing, CI/CD and deployment follow the pub* packages: a pubrules `service` repository with Gherkin features on pubtest and generated CI. Its infrastructure is its own: Terraform in the data repo, nothing shared with shared-infra.

## What EEX publishes

The [French Auctions for Power Guarantees of Origin](https://www.eex.com/en/markets/energy-certificates/french-auctions-power) page links three yearly result archives and one monthly results workbook. Together they cover the auctions from 2019 to now. The page is server-rendered HTML with plain links, so discovery can parse it without a headless browser.

| Published | File | Type | Use |
| --- | --- | --- | --- |
| 2026-11-19 | [GO 2026 Global Results](https://www.eex.com/fileadmin/EEX/Downloads/Registry_Services/French_Auctions_for_Guarantees_of_Origin/20261119_GO_2026_GLOBAL_Results.zip) | zip, 692 KB | Results |
| 2026-11-18 | [July 2026 detailed results](https://www.eex.com/fileadmin/EEX/Downloads/Registry_Services/French_Auctions_for_Guarantees_of_Origin/20261118_July_2026_21_GLOBAL_Results_detailedresults.xlsx) | xlsx | Results |
| 2025-11-20 | [GO 2024-2025 Global Results](https://www.eex.com/fileadmin/EEX/Downloads/Registry_Services/French_Auctions_for_Guarantees_of_Origin/20251119_GO_2024_2025_GLOBAL_Results.zip) | zip, 3 MB | Results |
| 2024-04-23 | [GO 2019-2023 Global Results](https://www.eex.com/fileadmin/EEX/Downloads/Registry_Services/French_Auctions_for_Guarantees_of_Origin/GO_2019-2023_Global_Results.zip) | zip, 4 MB | Results |
| 2025-12-08 | [Calendar 2026](https://www.eex.com/fileadmin/EEX/Downloads/Registry_Services/Guarantees_of_Origin_Documentation/2025_12_08_-_EEX_Registry_services_-_Customer_Information_-_French_GO_Auctions_Calendar_2026.pdf) | pdf | Reference |
| 2021 to 2026 | Customer notices, terms, FAQ (6 files) | pdf | Reference |

The page also shows inline tables for the latest auction, by region (12 regions) and by technology (wind, hydro, solar, thermal), with volume offered (MWh), volume allocated (MWh) and weighted average price (EUR/MWh). It also has an inline 2026 calendar of order book open and close dates per production month.

I downloaded and unpacked the three archives and the monthly workbook. They hold 92 files:

| Archive | Files | Formats | Auctions covered |
| --- | --- | --- | --- |
| GO 2019-2023 | 60 | 54 xlsx, 6 csv | Sept 2019 to Mar 2024 (production months Mar 2019 to Dec 2023), plus one summary workbook |
| GO 2024-2025 | 20 | xlsx | Apr 2024 to Nov 2025 (production months Jan 2024 to Aug 2025) |
| GO 2026 | 12 | xlsx | Jan 2026 to Nov 2026 (production months Sept 2025 to Jul 2026) |
| Monthly workbook | 1 | xlsx | Nov 2026, byte for byte the same as the last file in the 2026 archive |

Each auction file has one sheet: the auction's participant count, then one row per region and technology with total volume auctioned, total volume sold, weighted average price (EUR/MWh) and the number of winners. Region and technology names are in French ("Eolien onshore", "Hydraulique"). Older files carry two empty "My Total Volume" columns, the csv files use semicolons and decimal commas, unsold cells hold "-", and some headers have broken accents ("â‚¬") that the parser must repair.

What this means for the design:

- **Archives are republished under new names.** The 2026 archive is re-released each month with one more file, at a new URL. Raw files are stored by content hash, so a member already seen is stored once.
- **One production month can have two auctions.** November 2022 was auctioned on 15 Feb and again on 15 Mar 2023 (the second with only 11 segments), and July 2026 on 21 Oct and 18 Nov 2026. These are separate auctions, not duplicates, so an auction is keyed by its date and EEX's auction number, never by production month.
- **One file in the 2019-2023 archive is a summary.** `Resultats_encheres_20.xlsx` restates the 2019 and 2020 auctions in a different layout (region totals and technology totals, not region by technology). It repeats data that the per-auction files already hold, so the select stage leaves it out.
- **The inline tables are a free check.** Discovery stores the page HTML, so the parse stage can compare its totals for the latest auction with the page's own tables.

## Architecture

Every stage is the same runner with a different parser plugged in. The runner owns everything that is not specific to a data source: listing work items, skipping work already done, writing outputs atomically and logging. The parser owns only the transformation.

**Core concepts**

- **Artifact:** an immutable stored object with a URI, a SHA-256 content hash, a media type and a lineage record (which run, stage, parser and input produced it).
- **Work item:** one unit of a stage, such as one file to download or one Parquet file to merge. Each work item is a sub-stage.
- **Parser:** a class with a `name`, a semantic `version` and a `transform(input) -> outputs` method. Parsers are registered by name, so a pipeline config can pin them.
- **Manifest:** each stage run writes a Parquet manifest listing its work items and output artifacts. The next stage reads the latest successful manifest of the stage before it, which is what makes re-running from any stage possible.
- **Stage runner:** given a stage name, a pinned parser and an upstream manifest, it runs each work item, skips items whose output already exists, records failures without stopping the other items, and writes the stage's run log row.

**Parser versions.** A parser's version goes into its output path. Bumping the eex-french-auction parser from 1.0.0 to 1.1.0 and re-running from the parse stage writes new Parquet beside the old files instead of over them. Stage 5 then rebuilds DuckDB from whichever parse version the config pins. Rules: a patch bump for fixes that do not change output, a minor bump when output values or added columns change, a major bump when the canonical schema breaks. A code hash of the parser module is logged too, so an unbumped edit is still visible in the run log.

**Cache key.** A sub-stage's output path is derived from the input artifact's hash plus the parser name and version. Same input, same parser version means same output path, so the runner skips it unless called with `--force`.

**Storage layout** (bucket name to be decided):

```
gs://<bucket>/go-auctions/
  01-discover/eex-french-auction-page@1.0.0/run=<run_id>/page.html
  01-discover/eex-french-auction-page@1.0.0/run=<run_id>/files.parquet
  02-download/raw/sha256=<hash>/<original_filename>
  02-download/http-download@1.0.0/run=<run_id>/manifest.parquet
  03-select/eex-go-global-results-select@1.0.0/run=<run_id>/manifest.parquet
  04-parse/eex-french-auction@1.0.0/source=<hash>/auction_results.parquet
  04-parse/eex-french-auction@1.0.0/run=<run_id>/manifest.parquet
  05-database/auction-results-duckdb@1.0.0/go_auctions-<run_id>.duckdb
  05-database/latest.json
```

Raw downloads are stored by content hash, so a file republished under a new URL with the same bytes is stored once, and a changed file is stored as a new object without losing the old one.

*(The design doc showed a diagram here: ingest pipeline · 5 stages, each output stored.)*

Each stage writes to the bucket and the next stage reads from there, never from the previous stage's memory. The dashed rail is the run log: every stage writes its row to BigQuery.

## The five stages

| Stage | Parser | Input | Output | Sub-stages |
| --- | --- | --- | --- | --- |
| 1. Discover | `eex-french-auction-page` | The EEX page URL | Page HTML snapshot and `files.parquet` | One (the page) |
| 2. Download | `http-download` (generic) | Latest discover manifest | Every linked file stored by content hash, zip members unpacked | One per file, plus one per zip member |
| 3. Select | `eex-go-global-results-select` | Latest download manifest | A manifest of the files to parse, with a reason for each file left out | One (the whole manifest) |
| 4. Parse | `eex-french-auction` | Latest select manifest | One canonical Parquet file per auction file | One per auction file |
| 5. Database | `auction-results-duckdb` (generic) | Latest parse manifest | A versioned DuckDB file and `latest.json` | One per Parquet file |

**1. Discover.** Fetches the page, stores the HTML as an artifact, and extracts every file link. Each row in `files.parquet` has the URL, link text, published date from the table, file kind (`results_archive`, `results_monthly`, `calendar`, `notice`, `terms`, `faq`) and a `logical_key` such as `go-results-2026`. The logical key is what lets a republished archive be recognised as a newer version of something already known. The parser fails loudly if it finds no results files, which is how a site redesign shows up instead of a silent empty run.

**2. Download.** Downloads every discovered file, PDFs included. It sends a conditional request (ETag or Last-Modified when the server provides them) and downloads only when the file is new or changed. It streams to a temp object, hashes it, then moves it to `raw/sha256=<hash>/`. A zip is unpacked and each member becomes its own artifact and its own sub-stage, with the zip as its parent in the lineage. Requests are polite: one at a time, a short delay, retries with backoff, and a plain User-Agent.

**3. Select.** Decides which stored files this pipeline parses: the per-auction workbooks and csv files from the GO Global Results archives and the monthly workbook. It drops PDFs, the `Resultats_encheres_20.xlsx` summary, and any file whose hash it has already selected (the monthly workbook is always a copy of an archive member). Every file left out is listed with its reason, so the run log shows what was ignored and why. The rules are a versioned parser like any other, so changing what counts as a results file is a version bump and a re-run from this stage.

**4. Parse.** For each selected file, the eex-french-auction parser reads the sheet (xlsx or semicolon csv), repairs broken accents, maps the EEX columns to the canonical schema, normalises region and technology names to codes, and writes one Parquet file. Auction date and EEX's auction number come from the file name, the participant count from the sheet. Each output row keeps its lineage: source file hash, sheet, row number, parser name and version. Validation runs before writing: required columns present, sold volume not above auctioned volume, prices not negative, and totals that match the page's inline tables where they overlap. A file that fails validation is a failed sub-stage with the reason in the run log; the other files still go through.

**5. Database.** Builds a fresh DuckDB file from scratch on every run. For each Parquet file it deletes the rows from that source and inserts the new ones in one transaction, so re-merging a file is always safe. It then requires each (auction, region, technology) to appear once: since select already removed the summary and the copies, a second row means a parser or source problem, and the merge fails rather than guess. Then it creates the views the apps will query, runs row-count checks, uploads the file under a new versioned name, and only then updates `latest.json`. A failed merge never replaces the published database.

**Data notes travel with the data.** The database stage also writes a `data_notes` table into the same DuckDB file, so the app sees exactly the notes that belong to the data version it opened, with no BigQuery access. Each row has a severity (`info` or `warning`), a kind, the auction or production month it concerns, a plain-language message, the source file and the parser version that found it. Kinds to start with: `missing_auction_number`, `file_excluded`, `file_failed_validation`, `totals_mismatch_with_page` and `second_auction_for_month`. The run log in BigQuery stays the operator's view; `data_notes` is the reader's view.

**One source for notes, so they cannot drift.** A note is created once, by the stage that finds it, and written as a row in a `notes.parquet` file beside that stage's manifest in GCS, with a stable `note_id` (a hash of its kind, subject and source file), the `run_id` and the parser version. Both views are derived from those files, never recomputed. In BigQuery, `stage_notes` is an external table over the `notes.parquet` files, so it reads the very same rows with no copy and no insert that can fail. The database stage copies the notes behind the files it merged into `data_notes`. A note found on an earlier run and reused through the cache keeps its original `note_id` and `run_id`, and the DuckDB file holds a `build_info` row with the run id of every input, so any note in the app joins to `stage_notes` and `pipeline_stage_runs`.

Rebuilding from scratch is cheap at this size (92 source files, about 7 MB) and removes a whole class of drift bugs.

## Canonical auction schema (draft)

One row per auction per segment, where a segment is a region and technology pair, the breakdown every EEX file uses. The columns are chosen to also fit other certificate auctions later, such as other countries' GO auctions or I-REC sales. The EEX files fill every column below except the price range and the reserve price, which they don't publish.

| Column | Type | Example | Notes |
| --- | --- | --- | --- |
| `provider` | string | `eex` | Who runs the auction |
| `market` | string | `FR` | ISO country or market code |
| `certificate_type` | string | `GO` | GO, REGO, I-REC, REC |
| `energy_carrier` | string | `electricity` | Leaves room for gas and hydrogen GOs |
| `auction_id` | string | `eex-fr-go-20261118-21` | Auction date and EEX's auction number, from the file name |
| `auction_date` | date | 2026-07-22 | Order matching date |
| `production_period_start`, `production_period_end` | date | 2026-07-01, 2026-07-31 | Production month the GOs come from |
| `technology` | string | `wind` | Normalised list: wind, solar, hydro, thermal, other |
| `region` | string | `FR-ARA` | ISO 3166-2 code; `null` for national totals |
| `segment_level` | string | `region_x_technology` | Says which breakdown the row is, so totals are not double counted |
| `volume_offered_mwh` | double |  |  |
| `volume_allocated_mwh` | double |  |  |
| `price_weighted_avg_eur_mwh` | double |  |  |
| `price_min_eur_mwh`, `price_max_eur_mwh` | double |  | If published |
| `reserve_price_eur_mwh` | double | 0.15 | If published |
| `bidders_count`, `winners_count` | int |  | If published |
| `extras` | JSON |  | Provider columns with no canonical home yet |
| `source_sha256`, `source_sheet`, `source_row` | string, string, int |  | Lineage back to the raw file |
| `parser_name`, `parser_version` | string | `eex-french-auction`, `1.0.0` |  |

Units are fixed in column names rather than stored as separate columns, so a plot can never mix MWh and GWh by accident. The schema lives in code as one PyArrow schema, which the parse stage enforces on write and the merge stage uses to create the DuckDB table.

## BigQuery pipeline run log

One table, `pipeline_stage_runs`, with one row per stage per run. Sub-stages are a repeated nested field inside that row, so "one row per stage" holds while every file's outcome stays queryable. The runner writes a `running` row when a stage starts and a final row when it ends. A view, `pipeline_stage_runs_latest`, keeps the newest row per run and stage, so a crashed run still shows up as stuck in `running` rather than missing.

| Field | Type | Purpose |
| --- | --- | --- |
| `run_id` | STRING | One id for the whole pipeline run (ULID, sorts by time) |
| `pipeline` | STRING | `eex-french-go-auctions` |
| `stage_name`, `stage_index` | STRING, INT64 | `parse`, 4 |
| `parser_name`, `parser_version`, `parser_code_hash` | STRING | The transformer used, and a hash of its code |
| `code_version` | STRING | Git commit of the data repo |
| `trigger` | STRING | `schedule`, `manual` or `rerun` |
| `rerun_from_stage`, `parent_run_id` | STRING | Set when a run starts mid-pipeline from an earlier run's outputs |
| `status` | STRING | `running`, `succeeded`, `partial`, `failed`, `skipped` |
| `started_at`, `finished_at`, `logged_at` | TIMESTAMP |  |
| `upstream_manifest_uri`, `output_manifest_uri` | STRING | The stage's input and output |
| `items_total`, `items_succeeded`, `items_cached`, `items_failed` | INT64 | Sub-stage counts |
| `rows_out`, `bytes_out` | INT64 |  |
| `config` | JSON | Pinned parser versions and options for the run |
| `error_class`, `error_message` | STRING | Stage-level failure |
| `host` | STRING | Where it ran: `cloud-run`, `github-actions` or `local` |
| `items` | ARRAY of STRUCT | One entry per sub-stage: `item_key`, `input_uri`, `input_sha256`, `output_uri`, `output_sha256`, `status`, `rows_out`, `bytes`, `started_at`, `duration_ms`, `error_class`, `error_message` |

The table is partitioned by `started_at` day and clustered by `pipeline` and `stage_name`. Queries this answers directly: which parser version produced the current DuckDB file, which workbooks failed parsing in the last run and why, and whether a re-run from stage 3 used the same download manifest as the run before it.

**Tracing a run to GitHub and to its logs.** The `ingest` and `deploy` workflows create the `run_id` themselves and pass it to the Cloud Run job together with the GitHub run id, attempt, workflow, commit and actor. Each stage row stores these in a `trigger_context` record, plus the Cloud Run execution name and a link to that execution's logs in Cloud Logging. The workflow waits for the execution, then writes the run's stage table from BigQuery into its job summary with the `run_id`, so the link works in both directions. Scheduled runs have no GitHub run; their `trigger_context` holds the Scheduler job and execution instead.

**Diagnosing failures.** For anything that fails inside the runner, the row is enough to start: which stage and file failed, the error class and message, the last 20 lines of the traceback, the parser version and the input's hash, plus the log link for the full output. A crash mid-stage shows as a row stuck at `running` with no final row. Failures before the runner starts, such as an image that does not pull, an out-of-memory kill or a timeout, never reach BigQuery. For those the workflow reports the Cloud Run execution's own status and fails its run, so every failure shows up in the Actions tab either way.

Rows are written with the BigQuery client's insert API. For local development the runner can write the same rows to a local JSONL file instead, so tests never need GCP.

## Serving DuckDB to Streamlit

I'd start without a separate data server. The database stage publishes a versioned DuckDB file to GCS and points `latest.json` at it. Each Streamlit app, which I'd expect to run on Cloud Run behind data.sustenaut.eu/go-auctions, downloads that file at start-up, opens it read-only, and checks `latest.json` every few minutes for a newer version. This works because the dataset is small (likely tens of MB at most) and only changes once a month after each auction.

This also sidesteps DuckDB's single-writer limit: the pipeline writes a private file, and apps only ever read published copies.

The app reads `data_notes` in three places: a short banner when the data has warnings, a "Data notes" section listing them, and marks on the plots themselves, such as a shaded gap where an auction is missing, filtered to the months a plot shows.

No MotherDuck and no separate query server: at this size a file per app is enough. Access is not public. The app runs on Cloud Run behind IAP with an access list, as the other Sustenaut services do, using pubhost's `cloud-run-service` and `cloud-run-access` modules. Apps query the stable views (for example `auction_results_current`), not the raw tables, so the tables can change underneath them.

## Testing, CI/CD and deployment: the pub* standards

data follows the same setup as the other Sustenaut repositories, through [pubrules](https://github.com/Sustenaut/pubrules) and the packages split off it. The closest models are [maps](https://github.com/Sustenaut/maps), a `service` repository that downloads open data and builds a site from it, and shared-infra's uptime probe, a Cloud Run job that appends rows to BigQuery. data copies their patterns but shares none of their infrastructure.

| Area | Standard | What it means for data |
| --- | --- | --- |
| Repository kind | [pubrules](https://github.com/Sustenaut/pubrules) `service` | `pubrules init --kind=service --project=data` writes the managed and seeded files: `./pubrules`, `AGENTS.md`, `pubrules-python.mk`, `tests/requirements*.txt`, `./with-secrets`. `./pubrules sync --check` keeps them in step. |
| Tests | [pubtest](https://github.com/Sustenaut/pubtest) Gherkin steps on pytest-bdd | Behaviour is specified in `tests/features/*.feature` and driven through the `data` command, as a user would run it: `When I run "data run --from parse"`, `Then it succeeds`. EEX is replaced by `Given a fake "eex" service` serving the saved page and real sample files from each era. GCS and BigQuery are replaced by the local storage and JSONL run log backends. Suites run on every core with coverage, through `make functional`. |
| CI | pubrules' generated `pr.yml` and `main.yml` | Written by `pubrules sync` from the `ci` block of `pubrules.json`: managed-file check, shellcheck, `terraform fmt` and `validate` on `infra/`, `make functional`, the SonarQube Cloud scan, and `ci / passed` as the one required check in main's ruleset. |
| Secrets | [pubsec](https://github.com/Sustenaut/pubsec) and Bitwarden | Any local command needing a secret runs as `./with-secrets ...` against a Bitwarden project `Sustenaut`. In GCP nothing holds a key: the job runs as its own service account, and GitHub acts through data's own Workload Identity pool. |
| Infrastructure | [pubhost](https://github.com/Sustenaut/pubhost) | Terraform lives in data's `infra/`, with its own state, applied from CI by pubhost's `terraform.yml`. It uses pubhost's `cloud-run-service` and `cloud-run-access` modules for the app later, and pubhost's `docker-build` action for the image. |
| Deploy needs | [pubdeploy](https://github.com/Sustenaut/pubdeploy) | The bucket, dataset, table and secrets the job needs go in the `deploy` block of `pubrules.json`, so `./pubdeploy walk` can check them. |
| Versioning | [pubrel](https://github.com/Sustenaut/pubrel) | Not used for the service itself, since a service deploys rather than releases. Parser versions stay as the semantic versions in code described above. |

**What data's Terraform owns.** The bucket, the BigQuery dataset and `pipeline_stage_runs` table, an append-only custom role, the job's service account, a deployer account bound to a Workload Identity pool for the data repo, the Artifact Registry repository, the Cloud Run job `data-ingest` and its Cloud Scheduler trigger. Later it adds the Cloud Run app and its IAP access list. The only thing outside data is the DNS record for `data.sustenaut.eu`, since the sustenaut.eu zone is managed elsewhere: one site entry, added when the app exists.

**Where it runs.** The pipeline is a Cloud Run job in the `sustenaut` GCP project, europe-north1, started weekly by Cloud Scheduler from europe-west1, since Scheduler has no europe-north1 region. A deploy workflow runs after `main` passes and points the job at the new image.

**Least access.** The job's service account may read and write only the data bucket and may only append rows to `pipeline_stage_runs`. It cannot change or delete a row it wrote, which is why the run log is append-only, with a `running` row and a final row instead of an update.

## Re-running stages with new parser versions

A GitHub Actions workflow with parameters is enough; no dedicated page is needed now. Parser versions are chosen in code, not at run time, so most re-runs happen without anyone starting them.

- **Versions are pinned in the repo.** `pipelines/eex_french_go_auctions.yaml` pins each stage's parser version. Bumping one is a pull request, reviewed and tested like any change. A run can only use versions that are merged and deployed.
- **The default run works out where to start.** `data run` with no `--from` compares each stage's pinned version with the version in its latest successful manifest. It starts at the earliest stage whose parser changed or whose input has new files. Everything else is a cache hit, so it is quick.
- **Deploy triggers that run.** After `main` passes, the deploy workflow updates the job's image and starts one run. Merging a parse parser bump therefore re-parses and re-merges by itself, without downloading anything again. The weekly schedule picks up new EEX files the same way.
- **Manual runs are a workflow dispatch.** An `ingest` workflow with inputs `from` (auto, discover, download, select, parse or database), `to` and `force` starts the Cloud Run job with those arguments. It can be run from the Actions tab, `gh workflow run`, or by me. GitHub provides the sign-in, records who started what, and keeps the logs.
- **Each run reports itself.** The workflow writes a table to its job summary from the run log: one line per stage with status, parser version and item counts, and any failed files with their errors.
- **Rollback is a revert.** Old outputs are never overwritten, so reverting a version pin makes the next run reuse the earlier Parquet files instead of re-parsing.

A page becomes worth building when someone other than us needs to see pipeline state. Then a small status tab in the Streamlit app, reading the run log view, would cover it.

## Repo layout and build plan

Python 3.12 managed with uv, plus httpx, selectolax (HTML), openpyxl or fastexcel (Excel), PyArrow, DuckDB, fsspec with gcsfs (storage), google-cloud-bigquery and Typer (CLI). Tests use pytest-bdd with pubtest's steps, pinned by pubrules.

```
data/
  pubrules.json         # kind service, ci, protect, deploy blocks
  with-secrets.json     # Bitwarden project data
  Makefile              # includes pubrules-python.mk, adds check
  Dockerfile            # the image the Cloud Run job runs
  pyproject.toml
  pipelines/eex_french_go_auctions.yaml   # stages, pinned parser versions, bucket
  src/ingest/
    core/       # artifact, storage, manifest, parser registry, stage runner, run log
    stages/     # discover.py, download.py, select.py, parse.py, database.py
    parsers/
      generic/  # http_download.py, auction_results_duckdb.py
      eex_french_auction/  # page.py, select.py, workbook.py
    canonical/  # auction_results schema
    cli.py      # data run eex-french-go-auctions [--from STAGE] [--to STAGE] [--force]
  tests/
    features/   # discover, download, select, parse, database, rerun, run-log .feature files
    steps/      # data's own steps, beside pubtest's
    fixtures/eex/   # saved page HTML and sample files from each era
  infra/        # data's own Terraform stack
  .github/workflows/  # pr.yml, main.yml (generated), terraform.yml, deploy.yml, ingest.yml
```

Each step below ends with something that runs and is tested.

1. **Inspect the source files.** Done on 22 Nov 2026: 92 files, their formats and the duplicates are described above. Pick sample files from each era (2019 xlsx, 2020 to 2021 csv, 2022 double auction, 2026) as test fixtures.
2. **Scaffold with pubrules.** `pubrules init --kind=service --project=data`, `pubrules lock`, the `ci` and `protect` blocks, and the generated CI green on an empty suite. Then the core: artifact and manifest types, storage interface (local and GCS), parser registry, stage runner with caching and per-item failure handling, and the JSONL run log. Features cover caching, `--force` and one failed item not stopping the rest.
3. **Stage 1, discover.** The page parser and `files.parquet`, with features run against a fake EEX service serving the saved HTML, including a redesigned page that must fail loudly.
4. **Stage 2, download.** Conditional downloads, content-addressed storage and zip unpacking, with features for a republished archive and an unchanged one.
5. **Stage 3, select.** The selection rules and the left-out list, with features for the summary workbook, PDFs and the monthly copy.
6. **Stage 4, parse.** The eex-french-auction parser for xlsx and csv, accent repair, normalisation, validation and the cross-check against the page's inline tables, with a feature per era and one for a version bump writing beside the old output.
7. **Stage 5, database.** DuckDB build, the uniqueness check, the views, and publishing with `latest.json`. Features cover re-running from parse and merge without the earlier stages, and the automatic start stage.
8. **BigQuery run log.** The BigQuery writer behind the same interface as the JSONL log, using append-only inserts, and the latest view.
9. **Infrastructure and deploy.** data's Terraform in `infra/` and its apply workflow, the Dockerfile, the `deploy` block, `deploy.yml` and the `ingest` dispatch workflow. Then a first full backfill from 2019.
10. **Hand-off check.** A short script that opens the published DuckDB read-only and answers a few sample questions, as the starting point for designing the Streamlit app.

Each step is its own pull request with `ci / passed` green. Steps 2 to 8 run end to end locally and in CI with fakes, so step 9 is the first that needs GCP credentials.

## Open questions

- [x] **GCP project:** data shares the existing `sustenaut` project, since this is a proof of concept. Its resources are still its own Terraform stack, named with a `data` prefix so they can move to a separate project later.
- [ ] **Auction numbers:** the 2026 files skip EEX auction numbers 8, 12, 16 and 20. Before the backfill I'd check with the calendar PDFs whether those were cancelled auctions or results EEX did not publish.
