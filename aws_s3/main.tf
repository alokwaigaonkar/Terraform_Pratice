terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  
    random = {
      source  = "hashicorp/random"
      version = "3.9.1"
    }
  }
}

provider "aws" {
  # Configuration options
}

resource "random_bytes" "random_id" {
  length = 8
}

resource "aws_s3_bucket" "example" {
  bucket = "my-tf-test-bucket-${random_bytes.random_id.hex}"
  force_destroy = true
  tags = {
    Name        = "alok-devops-bucket"
  }
}
