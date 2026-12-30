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
        bucket = "my-tf-test-bucket-ca15a1355701da30"
        key = "aws-vpc/backend.tfstate"
        region = "ap-south-1"

    }
}

resource "random_id" "vpc_id" {
  byte_length = 8
}

#VPC

resource "aws_vpc" "demo_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name        = "alok-vpc-yt-${random_id.vpc_id.hex}"
  }
}
#Private Subnet
resource "aws_subnet" "private_subnet" {
  vpc_id            = aws_vpc.demo_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-south-1a"
  tags = {
    Name        = "alok-private-subnet-yt-${random_id.vpc_id.hex}"
  }
}
#Public Subnet
resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.demo_vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "ap-south-1a"
  tags = {
    Name        = "alok-public-subnet-yt-${random_id.vpc_id.hex}"
  }
}

#Internet Gateway
resource "aws_internet_gateway" "alok-internet-gateway" {
  vpc_id = aws_vpc.demo_vpc.id
  tags = {
    Name        = "alok-internet-gateway-yt-${random_id.vpc_id.hex}"
  }
}

#Routing Table
resource "aws_route_table" "alok-route-table" {
  vpc_id = aws_vpc.demo_vpc.id
  tags = {
    Name        = "alok-route-table-yt-${random_id.vpc_id.hex}"
  }
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.alok-internet-gateway.id
  }
}
#Routing Table Association
resource "aws_route_table_association" "public" {
  route_table_id = aws_route_table.alok-route-table.id
  subnet_id = aws_subnet.public_subnet.id
}


resource "aws_security_group" "nginx_sg" {
  vpc_id = aws_vpc.demo_vpc.id
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
  }
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["18.206.107.24/29"]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
  }

  tags = {
    Name = "nginx-sg"
  }
}