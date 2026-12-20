terraform {
  backend "s3" {
    key          = "labs/01-s3-basics/terraform.tfstate"
    region       = "ap-southeast-1"
    encrypt      = true
    use_lockfile = true
  }
}
