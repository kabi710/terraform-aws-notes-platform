variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-1"
}

variable "project" {
  description = "Project name, used in tags"
  type        = string
  default     = "terraform-aws-notes-platform"
}

variable "owner" {
  description = "Your GitHub username (not your email)"
  type        = string
}

variable "env" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "existing_bucket_name" {
  description = "Name of the bucket created by hand"
  type        = string
}
