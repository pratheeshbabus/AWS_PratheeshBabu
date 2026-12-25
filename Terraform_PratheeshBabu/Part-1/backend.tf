terraform {
  backend "s3" {
    bucket       = "pratheesh-terraform-state-539038762935"
    key          = "terraform-assignment/part-1/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
