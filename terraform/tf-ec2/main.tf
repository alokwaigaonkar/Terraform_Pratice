terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }

  }
}

provider "aws" {
  region = "ap-south-1"
}

data "aws_vpc" "name" {
  tags = {
    "name" = "alok-vpc-yt-8b8b2de0f708f4f3"
  }
}

output "aws_vpc" {
  value = data.aws_vpc.name
}