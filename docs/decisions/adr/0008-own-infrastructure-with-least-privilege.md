---
status: accepted
date: 2026-11-22
decision-makers: David
---

# An infrastructure stack of its own, with least privilege

## Context and Problem Statement

data needs a bucket, a BigQuery dataset, a Cloud Run job and service, a
scheduler, a registry, accounts and secrets. Sustenaut's other services
live in shared-infra, which is due to be broken up. Where does data's
infrastructure live, and how much may its automation do?

## Decision Drivers

- Keep data separate from shared-infra (David).
- Low cost and little ceremony for a proof of concept.
- CI that applies Terraform must not be able to make itself owner of the
  project.
- Never delete something in production by accident.

## Considered Options

- Resources in shared-infra.
- **Data's own Terraform stack in `infra/`, in the shared `sustenaut` GCP
  project, with names prefixed `data-`.**
- A GCP project of its own.

## Decision Outcome

Chosen option: **its own stack in the shared project**. David: keep it
separate, but share the project "because this is a PoC".

- Terraform in `infra/`, state in `gs://sustenaut-tfstate/data`, applied
  from main by pubhost's `terraform.yml` through Workload Identity
  Federation. A PR runs only `fmt` and `validate`: merging is the approval.
- shared-infra creates data's service accounts and custom roles; data's
  Terraform account gets roles limited by name to data's own resources, and
  IAM and actAs only on its own accounts. Project-wide
  `iam.serviceAccountAdmin` could have reached the owner account.
- Each runtime account gets the narrowest role: the job `objectUser` on its
  bucket, deploys a custom `dataJobDeployer` role on the job only.
- pubhost refuses a plan that deletes anything unless the merged PR has the
  `terraform-destroy` label.
- A resource a failed apply left half-made is adopted with `removed`
  (`destroy = false`) and `import` blocks, never deleted and recreated.

### Consequences

- Good: data can move to its own project later by changing a variable.
- Good: an accidental delete needs a deliberate label.
- Bad: least privilege was found by trial: the first applies failed on
  missing grants, one at a time (Cloud Run, Scheduler and Artifact Registry
  ignore IAM name conditions), and each fix was a shared-infra PR.
- Bad: two repositories must change together whenever data needs a new
  kind of resource.

## More Information

[Plan: ingest pipeline design](../plans/2026-11-22-ingest-pipeline-design.md),
"What data's Terraform owns" and "Least access";
[docs/operations.md](../../operations.md).
