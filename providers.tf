terraform {
  required_version = ">= 1.16.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket = "terraform"
    region = "us-west-1"
    key    = "dev.tf"
  }
}


provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      ManagedBy = "Terraform"
      Company   = var.company
    }
  }
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true
  endpoints {
    s3        = "http://192.168.123.19:4566"
    s3control = "http://192.168.123.19:4566"
  }
}