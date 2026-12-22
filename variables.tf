variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-1"
}

variable "project" {
  description = "Project name, used in names and tags"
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

variable "private_db_tier" {
  description = "Phase 7 switch. When true, NAT is turned on. Costs about 5x more per hour."
  type        = bool
  default     = false
}
