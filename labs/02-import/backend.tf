terraform {
  backend "s3" {
    key          = "labs/02-import/terraform.tfstate"
    region       = "ap-southeast-1"
    encrypt      = true
    use_lockfile = true
  }
}
