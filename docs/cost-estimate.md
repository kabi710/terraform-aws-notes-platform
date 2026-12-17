# Cost Estimate (AWS Pricing Calculator, ap-southeast-1)

**Date checked:** 2026-12-17  
**Region:** Asia Pacific (Singapore)  
**Currency:** USD

## AWS Resource Pricing

| Item | Monthly (USD) | Per Hour (USD) |
|---|---:|---:|
| EC2 (t3.micro, Linux, On-Demand) | $9.64 | $0.01321 |
| EBS gp3 (8 GB, no snapshots) | $0.77 | $0.00105 |
| Public IPv4 address (1 in use) | $3.65 | $0.00500 |
| NAT Gateway (1 standard, 1 GB/month) | $43.13 | $0.05908 |

*Hourly costs are calculated using 730 hours per month. NAT includes 1 GB of monthly data processing.*

## Project Deployment Costs

**Core mode (1 EC2 + 1 public IP + 8 GB disk, NAT disabled):**

- Estimated monthly cost: **$14.06**
- Estimated hourly cost: **$0.01926**

**Private tier (adds NAT Gateway, second EC2, second public IP, and second 8 GB disk):**

- Estimated monthly cost: **$74.90**
- Estimated hourly cost: **$0.10260**

The private-tier estimate assumes the second EC2 and disk have the same specifications as the first. NAT data processing is estimated at 1 GB/month.

## Free Resources

The following generally have no hourly infrastructure charge:

- VPC
- Subnets
- Route tables
- Internet Gateway
- Security groups
- IAM
- S3 Gateway Endpoint

Other usage charges may still apply.

## Cost Safeguards

- AWS Free plan credits remaining: **$94.56 USD** (checked 2026-12-17).
- Free plan expires: **2027-02-03**, or earlier if credits are exhausted.
- Monthly AWS budget: **$10 USD**, with alerts at 50%, 80%, and 100% actual spending and 100% forecasted spending.
- NAT Gateway disabled by default.
- Destroy billable resources after every project session.
- Check for leftover resources and monitor AWS Billing.

**Note:** These are AWS Pricing Calculator estimates before applicable credits, discounts, and taxes. Actual charges depend on usage. Budget alerts do not automatically stop spending.