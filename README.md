# terraform-aws-notes-platform

Terraform on AWS: a VPC, IAM, and one EC2 running a Dockerized notes API,
deployed through GitHub Actions with a manual approval gate.

Status: work in progress (Phase 0 done).

## Conventions
- Region: ap-southeast-1
- Tags on every resource: Project=terraform-aws-notes-platform, Owner=<kabi710>, Env=dev
- No long-lived AWS keys. Short-term login locally, OIDC in CI.
- State, plans and tfvars are never committed.
- Destroy everything at the end of every session.
