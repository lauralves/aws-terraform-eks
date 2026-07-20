variable "project_name" {
  default = "aws-terraform-eks-lab"
}

variable "tags_dev" {
  default = {
    Name        = "Develop Environment"
    Environment = "dev"
  }
}

variable "region_default" {
  default = "us-east-1"
}

variable "cidr_vpc" {
  default = "10.0.0.0/16"
}
variable "instance_type" {
  default = "t3.medium"
}
