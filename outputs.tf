output "bucket_name" {
  description = "Name of the S3 Bucket"
  value       = aws_s3_bucket.mybucket.bucket
}

output "website_endpoint" {
  description = "Static Website Endpoint"
  value       = aws_s3_bucket_website_configuration.website.website_endpoint
}
