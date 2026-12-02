terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
    backend "s3" {
    bucket = "abdul-3654"
    key    = "environment/dev/terrafrom.tfstate"
    region = "ap-southeast-2"
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.aws_region
}
