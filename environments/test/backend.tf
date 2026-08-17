terraform {
  backend "s3" {
    bucket       = "sakib-terraform-state-495278513365"
    key          = "assignment-test/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
