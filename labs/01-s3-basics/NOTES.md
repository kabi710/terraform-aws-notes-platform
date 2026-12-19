# Phase 1 — Terraform Fundamentals with S3

## What I Built
- Created an AWS S3 bucket using Terraform.
- Configured public access blocking, versioning, encryption, and resource tags.
- Uploaded two versions of a test file to verify S3 versioning.
- Successfully destroyed the temporary infrastructure after testing.

## Terraform Commands
- `terraform init` — Initializes the project and downloads providers.
- `terraform fmt` — Formats Terraform configuration files.
- `terraform validate` — Checks configuration validity.
- `terraform plan` — Previews infrastructure changes.
- `terraform apply` — Creates or updates infrastructure.
- `terraform destroy` — Deletes Terraform-managed infrastructure.

## Terraform State
`terraform.tfstate` records the resources Terraform manages, including resource IDs, attributes, and outputs. It may contain sensitive information and must not be committed to Git.

## Drift Detection
I manually added a tag to my S3 bucket through the AWS Console. Terraform detected the difference using `terraform plan`. Running `terraform apply` removed the extra tag and restored the intended configuration.

## Resource Replacement (`-/+`)
`-/+` means Terraform plans to destroy and recreate a resource. This can cause data loss or downtime, so plans must be reviewed before applying.

## Issues and Fixes
- AWS CLI session expired — reauthenticated using `aws login --remote`.
- Verified resource creation, configuration, and deletion using Terraform and AWS CLI commands.