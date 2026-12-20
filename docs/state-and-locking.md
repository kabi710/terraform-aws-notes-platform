# Terraform State, Locking and Import

## 1. Why Store State in S3?
Storing Terraform state in AWS S3 allows multiple machines and CI/CD pipelines to access the same state instead of relying on one laptop.

## 2. State Locking
A lock prevents two Terraform operations from modifying the same state simultaneously. During testing, Terminal A held the lock, causing Terminal B's `terraform plan` to fail. Cancelling Terminal A released the lock.

## 3. Why Is the Bucket Name Separate?
`backend.tf` defines how and where state is stored, while `backend.hcl` supplies the actual S3 bucket name. This keeps the configuration reusable across different AWS accounts.

## 4. Terraform Import
Import connects an existing AWS resource to Terraform's state so Terraform can manage it. It does not create a new resource or automatically write the Terraform configuration.

## 5. `prevent_destroy` and Bootstrap State
`prevent_destroy = true` protects the state-storage S3 bucket from accidental deletion through Terraform while the lifecycle rule remains configured.

Bootstrap's own state file is stored locally. Losing it could make Terraform lose track of the state bucket, requiring recovery or re-import.