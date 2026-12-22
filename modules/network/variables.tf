variable "name" {
  description = "Prefix for resource names"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR such as 10.0.0.0/16."
  }
}

variable "subnets" {
  description = "Subnets from network-plan.json"
  type = list(object({
    name = string
    cidr = string
    az   = string
  }))

  # Guard rail 1: the name decides public or private.
  validation {
    condition     = alltrue([for s in var.subnets : startswith(s.name, "public") || startswith(s.name, "private")])
    error_message = "Every subnet name must start with \"public\" or \"private\"."
  }

  # Guard rail 2: the zone must really exist in this region.
  validation {
    condition     = alltrue([for s in var.subnets : contains(data.aws_availability_zones.available.names, s.az)])
    error_message = "Every subnet az must be an available zone in this region."
  }
}

variable "region" {
  description = "AWS region, used to build the S3 service name"
  type        = string
}

variable "enable_nat" {
  description = "Create a NAT gateway so private subnets can reach the internet. Costs money."
  type        = bool
  default     = false
}
