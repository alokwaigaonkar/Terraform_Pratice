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
        key = "aws-s3-web-host/backend.tfstate"
        region = "us-east-1"

    }
}

resource "random_id" "bucket_id" {
  byte_length = 8
}

resource "aws_s3_bucket" "web_host_bucket" {
  bucket = "alok-s3-bucket-web-host-${random_id.bucket_id.hex}"
  tags = {
    Name        = "alok-bucket-web-host-${random_id.bucket_id.hex}"
    Environment = "testing"
  }
}

resource "aws_s3_object" "web_object" {
    for_each =  fileset("${path.module}/../web-files","**")
    bucket = aws_s3_bucket.web_host_bucket.bucket
    source = "${path.module}/../web-files/${each.value}"
    key = each.value
    content_type = lookup(
        {
            "index.html" = "text/html",
            "style.css"  = "text/css",
            "script.js"  = "application/javascript"
        },
        each.value,
        "application/octet-stream"
    )

}

resource "aws_s3_bucket_website_configuration" "web_host_bucket_config" {
  bucket = aws_s3_bucket.web_host_bucket.bucket

  index_document {
    suffix = "index.html"
  }
}

resource "aws_s3_bucket_policy" "allow_access_from_another_account" {
  bucket = aws_s3_bucket.web_host_bucket.id
  policy = jsonencode(
    {
    Version = "2012-10-17",
    Statement= [
        {
            Sid= "PublicReadGetObject",
            Effect= "Allow",
            Principal= "*",
            Action= [
                "s3:GetObject"
            ],
            Resource= [
                "arn:aws:s3:::${aws_s3_bucket.web_host_bucket.id}/*"
            ]
        }
    ]
}
  ) 
}

resource "aws_s3_bucket_public_access_block" "web_host_bucket_public_access" {
  bucket = aws_s3_bucket.web_host_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

output "aws-web-link" {
  value = aws_s3_bucket_website_configuration.web_host_bucket_config.website_endpoint
  
}