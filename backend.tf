terraform {
  backend "s3" {
    bucket       = "terraform-3tier-projectbkt-6767"
    key          = "3tier/prod/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
    encrypt      = true
  }
}