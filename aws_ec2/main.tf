

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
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


