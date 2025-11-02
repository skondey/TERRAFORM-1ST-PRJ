# main.tf

terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "default"
} 
terraform {
  backend "s3" {
    bucket         = "terraform-sk20"
    key            = "terraform-sk20/backed/temp-files.tf"
    region         = "us-east-1"
    encrypt        = true
  }
}
module "ec2_instance" {
  source         = "./modules/ec2_instance"
  ami_id         = "var.ami_id"
  instance_type  = "var.instance_type"
  instance_name  = "var.instance_name"
  }
