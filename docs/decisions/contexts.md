# Decision contexts

Each Y-statement names one or more of these in its `context:` field, so the
log can be read by area rather than by wording. `./pubrules decisions check`
rejects a context that isn't listed here; add one in the same pull request
that first needs it.

- `ingest`: the pipeline's stages, runner, parsers and the `data` command
- `data-quality`: what the data means, its checks, corrections and notes
- `app`: the Streamlit app and how people explore the data
- `infra`: Google Cloud resources, Terraform, and the deploys
- `security`: access, secrets, and what untrusted input can reach
- `ci`: the checks every pull request runs, and the runners
- `docs`: the documentation and who it is written for
- `process`: how the team and its agents work: tooling, conventions, this log
