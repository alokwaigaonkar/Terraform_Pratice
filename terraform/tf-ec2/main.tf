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
  region = "ap-south-1"
}

data "aws_vpc" "name" {
  tags = {
    "Name" = "alok-vpc-yt-8b8b2de0f708f4f3"
  }
}

data "aws_security_groups" "name" {
  tags = {
    "name" = "nginx-sg" 
  }
}

data "aws_subnet" "name" {
  tags = {
    "Name" = "alok-public-subnet-yt-8b8b2de0f708f4f3"
  }
}

resource "aws_instance" "data_instance" {
  ami = "ami-0960c2f9139091f16"
  instance_type = "t3.micro"
  vpc_security_group_ids = data.aws_security_groups.name.ids
  subnet_id = data.aws_subnet.name.id
  tags = {
    "Name" = "aws_data_source_ec2_instance" 
  }
}