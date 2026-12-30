terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

locals {
  project = "something"
}

resource "aws_vpc" "my_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    "Name" = "my_vpc-${local.project}"
  }
}
resource "aws_subnet" "my_subnet" {
  vpc_id = aws_vpc.my_vpc.id
  cidr_block = "10.0.${count.index}.0/24"
  count = 2
  tags = {
    "Name" = "${local.project}-subnet-${count.index}" 
  }
}



resource "aws_instance" "my_instances" {
  for_each = var.ec2_config

  ami = each.value.ami
  instance_type = each.value.instance_type
  subnet_id = element(aws_subnet.my_subnet[*].id ,index( keys(var.ec2_config) , each.key) % length(aws_subnet.my_subnet))




  # using list
  # ami = var.ec2_config[count.index].ami
  # instance_type = var.ec2_config[count.index].instance_type
  # subnet_id = element(aws_subnet.my_subnet[*].id,count.index)
  # count = length(var.ec2_config)


  tags = {
    "Name" = "${local.project}-ec2-${each.key}"
  }
}