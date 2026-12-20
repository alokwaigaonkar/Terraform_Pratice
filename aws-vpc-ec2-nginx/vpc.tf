resource "random_id" "vpc_id" {
  byte_length = 8
}

#VPC

resource "aws_vpc" "nginx-server-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name        = "nginx-server-vpc-${random_id.vpc_id.hex}"
  }
}
#Private Subnet
resource "aws_subnet" "nginx-server-private_subnet" {
  vpc_id            = aws_vpc.nginx-server-vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"
  tags = {
    Name        = "nginx-server-private_subnet-${random_id.vpc_id.hex}"
  }
}
#Public Subnet
resource "aws_subnet" "nginx-server-public_subnet" {
  vpc_id            = aws_vpc.nginx-server-vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1a"
  tags = {
    Name        = "nginx-server-public_subnet-${random_id.vpc_id.hex}"
  }
}

#Internet Gateway
resource "aws_internet_gateway" "nginx-server-internet-gateway" {
  vpc_id = aws_vpc.nginx-server-vpc.id
  tags = {
    Name        = "nginx-server-internet-gateway-yt-${random_id.vpc_id.hex}"
  }
}

#Routing Table
resource "aws_route_table" "nginx-server-route-table" {
  vpc_id = aws_vpc.nginx-server-vpc.id
  tags = {
    Name        = "nginx-server-route-table-yt-${random_id.vpc_id.hex}"
  }
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.nginx-server-internet-gateway.id
  }
}
#Routing Table Association
resource "aws_route_table_association" "public" {
  route_table_id = aws_route_table.nginx-server-route-table.id
  subnet_id = aws_subnet.nginx-server-public_subnet.id
}

