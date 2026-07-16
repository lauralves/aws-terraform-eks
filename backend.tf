terraform {
  backend "s3" {
    bucket = "aws-terraform-eks-lab"
    key    = "backend/2026/terraform.tfstate"
    region = "us-east-1"
  }
}