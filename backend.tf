terraform {
  backend "s3" {
    bucket = "tfstate-terraform-eks"
    key    = "backend/2026/terraform.tfstate"
    region = "us-east-1"
  }
}