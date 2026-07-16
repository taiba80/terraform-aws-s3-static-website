# Create S3 Bucket
resource "aws_s3_bucket" "mybucket" {
  bucket = var.bucketname

  tags = {
    Name        = "Terraform S3 Static Website"
    Environment = "Learning"
    ManagedBy   = "Terraform"
    Author      = "Taiba Kamal"
  }
}

# Configure Bucket Ownership
resource "aws_s3_bucket_ownership_controls" "ownership" {
  bucket = aws_s3_bucket.mybucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

# Allow Public Access
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.mybucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Apply Bucket ACL
resource "aws_s3_bucket_acl" "acl" {

  depends_on = [
    aws_s3_bucket_ownership_controls.ownership,
    aws_s3_bucket_public_access_block.public_access
  ]

  bucket = aws_s3_bucket.mybucket.id
  acl    = "public-read"
}

# Upload index.html
resource "aws_s3_object" "index" {

  bucket = aws_s3_bucket.mybucket.id
  key    = "index.html"
  source = "index.html"

  content_type = "text/html"
  acl          = "public-read"
}

# Upload error.html
resource "aws_s3_object" "error" {

  bucket = aws_s3_bucket.mybucket.id
  key    = "error.html"
  source = "error.html"

  content_type = "text/html"
  acl          = "public-read"
}

# Configure Static Website Hosting
resource "aws_s3_bucket_website_configuration" "website" {

  bucket = aws_s3_bucket.mybucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }

  depends_on = [
    aws_s3_bucket_acl.acl
  ]
}
