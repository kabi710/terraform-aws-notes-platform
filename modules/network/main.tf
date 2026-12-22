# Ask AWS which zones exist in this region.
data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  # Turn the list into a map keyed by name. "public-a" becomes part of the address.
  subnets = {
    for s in var.subnets : s.name => {
      cidr   = s.cidr
      az     = s.az
      public = startswith(s.name, "public")
    }
  }
}

resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.name}-vpc"
  }
}

resource "aws_subnet" "this" {
  for_each = local.subnets

  vpc_id                  = aws_vpc.this.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = each.value.public

  tags = {
    Name = "${var.name}-${each.key}"
    Tier = each.value.public ? "public" : "private"
  }
}
