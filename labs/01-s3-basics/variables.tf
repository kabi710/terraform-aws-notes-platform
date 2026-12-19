variable "region" {
  description = "AWS region for everything in this project"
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

  validation {
    condition     = contains(["dev", "test"], var.env)
    error_message = "env must be \"dev\" or \"test\"."
  }
}

variable "suffix_bytes" {
  description = "Random bytes in the bucket-name suffix"
  type        = number
  default     = 4
}

variable "versioning_enabled" {
  description = "Keep old versions of objects"
  type        = bool
  default     = true
}

variable "extra_tags" {
  description = "Extra tags for the bucket"
  type        = map(string)
  default     = {}
}
