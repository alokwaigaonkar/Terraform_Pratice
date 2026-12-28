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
        key = "aws-project-vpc-ec2-nginx/backend.tfstate"
        region = "ap-south-1"

    }
}

