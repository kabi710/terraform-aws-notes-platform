# Phase 3 — AWS Network Design

## 1. Network Layout

**VPC:** `10.0.0.0/16`  
**Region:** `ap-southeast-1` (Singapore)

| Subnet | CIDR | Availability Zone | Type |
|---|---|---|---|
| public-a | 10.0.0.0/24 | ap-southeast-1a | Public |
| public-b | 10.0.1.0/24 | ap-southeast-1b | Public |
| private-a | 10.0.10.0/24 | ap-southeast-1a | Private |
| private-b | 10.0.11.0/24 | ap-southeast-1b | Private |

## 2. Routing

- **Public route table:** Routes internet traffic (`0.0.0.0/0`) through the Internet Gateway.
- **Private route table:** Has no general internet route. Allows local VPC traffic and access to S3 through the gateway endpoint.

## 3. S3 Gateway Endpoint

Allows resources inside the VPC to access Amazon S3 through AWS's network without requiring internet access or NAT. AWS does not charge an additional fee for S3 Gateway Endpoints.

## 4. NAT Gateway Switch

`private_db_tier` controls whether NAT infrastructure is created. It is disabled by default (`false`) to avoid unnecessary AWS charges.

## 5. Input Validation

Terraform validation rules reject invalid subnet names and unavailable Availability Zones before infrastructure changes are applied.

## 6. Issues and Fixes

After destroying the network, `aws-leftovers-check.sh` reported two VPC endpoints as leftovers. Direct AWS CLI checks confirmed both were deleted (`InvalidVpcEndpointId.NotFound`).

The issue appears to be stale results from AWS's Resource Groups Tagging API. The cleanup script still needs improvement to avoid these false positives.