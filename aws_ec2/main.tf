

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
  backend "s3" {
        bucket = "my-tf-test-bucket-ca15a1355701da30"
        key = "aws-ec2/backend.tfstate"
        region = "ap-south-1"

    }
}

provider "aws" {
  # Configuration options
}

resource "aws_instance" "my_instance" {
    
    ami = "ami-0864a011ed449f3f0"
    instance_type = "t2.micro"
    
    tags = {
        name = "alok_instance_yt"
    }
}

data "aws_ami" "name" {
  most_recent = true
  owners = [ "amazon" ]
}
