locals {
  network_plan = jsondecode(file("${path.module}/network-plan.json"))
}

module "network" {
  source = "./modules/network"

  name       = var.project
  region     = var.region
  vpc_cidr   = local.network_plan.vpc
  subnets    = local.network_plan.subnets
  enable_nat = var.private_db_tier
}
