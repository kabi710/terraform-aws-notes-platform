output "bucket_name" {
  description = "Name of the lab bucket"
  value       = aws_s3_bucket.lab.id
}

output "bucket_arn" {
  description = "ARN of the lab bucket"
  value       = aws_s3_bucket.lab.arn
}

output "account_id" {
  description = "AWS account ID (kept out of screen output)"
  value       = data.aws_caller_identity.current.account_id
  sensitive   = true
}
