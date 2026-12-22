#!/usr/bin/env bash
# aws-leftovers-check.sh
# Lists AWS things from this project that are still alive, or that cost money.
# Exit codes: 0 = nothing found, 1 = leftovers found, 2 = a check could not run.
set -euo pipefail

REGION="${AWS_REGION:-ap-southeast-1}"
PROJECT="${PROJECT_TAG:-terraform-aws-notes-platform}"
# ARNs that contain this text are expected to stay (the state bucket).
KEEP_PATTERN="${KEEP_PATTERN:-tfstate}"

found=0
failed=0

# check "title" command...   runs the command and reports anything it prints.
check() {
  local title="$1"
  shift
  local out
  if ! out=$("$@" 2>&1); then
    echo "ERROR: could not run check: $title"
    printf '%s\n' "$out" | sed 's/^/  /'
    failed=1
    return 0
  fi
  out=$(printf '%s\n' "$out" | tr '\t' ' ' | sed '/^[[:space:]]*$/d')
  if [[ -n "$out" ]]; then
    echo "FOUND: $title"
    printf '%s\n' "$out" | sed 's/^/  /'
    found=1
  fi
}

# Anything with our Project tag, except what is meant to stay.
# The 12-digit account ID is masked so the output is safe to share.
tagged_resources() {
  aws resourcegroupstaggingapi get-resources \
    --region "$REGION" \
    --tag-filters "Key=Project,Values=$PROJECT" \
    --query 'ResourceTagMappingList[].ResourceARN' \
    --output text \
    | tr '\t' '\n' \
    | sed -E 's/:[0-9]{12}:/:ACCOUNT:/' \
    | { grep -v "$KEEP_PATTERN" || true; }
}

check "NAT gateways (any, not deleted)" \
  aws ec2 describe-nat-gateways --region "$REGION" \
  --query "NatGateways[?State!='deleted'].[NatGatewayId,State]" --output text

check "Elastic IPs (any)" \
  aws ec2 describe-addresses --region "$REGION" \
  --query "Addresses[].[PublicIp,AllocationId]" --output text

check "EC2 instances tagged $PROJECT" \
  aws ec2 describe-instances --region "$REGION" \
  --filters "Name=tag:Project,Values=$PROJECT" \
  "Name=instance-state-name,Values=pending,running,stopping,stopped" \
  --query "Reservations[].Instances[].[InstanceId,State.Name]" --output text

check "EBS volumes tagged $PROJECT" \
  aws ec2 describe-volumes --region "$REGION" \
  --filters "Name=tag:Project,Values=$PROJECT" \
  --query "Volumes[].[VolumeId,State]" --output text

check "EBS snapshots tagged $PROJECT" \
  aws ec2 describe-snapshots --region "$REGION" --owner-ids self \
  --filters "Name=tag:Project,Values=$PROJECT" \
  --query "Snapshots[].[SnapshotId,State]" --output text

check "VPCs tagged $PROJECT" \
  aws ec2 describe-vpcs --region "$REGION" \
  --filters "Name=tag:Project,Values=$PROJECT" \
  --query "Vpcs[].VpcId" --output text

check "Any tagged resource (tagging API, can lag a few minutes)" tagged_resources

if ((failed)); then
  echo "RESULT: incomplete, at least one check failed"
  exit 2
fi
if ((found)); then
  echo "RESULT: leftovers found in $REGION"
  exit 1
fi
echo "OK: no leftovers found in $REGION"
