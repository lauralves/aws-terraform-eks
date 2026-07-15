variable "project_name" {
  default = "aws-terraform-eks-lab"
}

variable "tags_dev" {
  default = ""
}

variable "region_default" {
  default = "us-east-1"
}

variable "cidr_vpc" {
  default = "10.0.0.0/16"
}
