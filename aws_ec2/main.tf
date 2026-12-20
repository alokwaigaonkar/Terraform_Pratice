

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
  backend "s3" {
        bucket = "alok-s3-bucket-yt-e6c3993ca00d83d3"
        key = "aws-ec2/backend.tfstate"
        region = "us-east-1"

    }
}

provider "aws" {
  # Configuration options
  region = var.region
}

resource "aws_instance" "my_instance" {
    
    ami = "ami-0864a011ed449f3f0"
    instance_type = "t2.micro"
    
    tags = {
        name = "alok_instance_yt"
    }
}


