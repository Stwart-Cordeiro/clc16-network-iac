terraform {
  backend "s3" {
    bucket       = "terraform-state-stwart-clc-16-545454455192-us-east-1-an"
    key          = "terraform/state"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true
  }
}
