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
   backend "s3" {
        bucket = "alok-s3-bucket-yt-e6c3993ca00d83d3"
        key = "aws-s3/backend.tfstate"
        region = "us-east-1"

    }
}

provider "aws" {
  # Configuration options
  region = var.region
}

resource "random_id" "bucket_id" {
  byte_length = 8
}

resource "aws_s3_bucket" "demo_bucket" {
  bucket = "alok-s3-bucket-yt-${random_id.bucket_id.hex}"

  tags = {
    Name        = "alok-bucket-yt-12345"
    Environment = "testing"
  }
}

resource "aws_s3_object" "demo_object" {
    bucket = aws_s3_bucket.demo_bucket.bucket
    source = "C:/Users/awaigaonkar/OneDrive - Deloitte (O365D)/Documents/terraform-pratice/aws_s3/myfile.txt"
    key    = "test.txt"
}

