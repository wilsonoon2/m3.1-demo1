terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "wilson-tfstate-bucket"     # Backend bucket (must exist first)
    key            = "demo/terraform.tfstate"    # Path inside the bucket
    region         = "ap-southeast-1"
    #dynamodb_table = "wilson-tfstate-lock"       # Optional but recommended
  }
}

provider "aws" {
  region = "ap-southeast-1"
}

# -----------------------------
# Example resource (S3 bucket)
# -----------------------------
resource "aws_s3_bucket" "demo" {
  bucket = "wilson-demo-bucket-12345"
}

# Optional: enable versioning
resource "aws_s3_bucket_versioning" "demo_versioning" {
  bucket = aws_s3_bucket.demo.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Optional: block public access
resource "aws_s3_bucket_public_access_block" "demo_pab" {
  bucket = aws_s3_bucket.demo.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

