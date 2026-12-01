output "s3_bucket_name" {
  description = "S3 bucket name"
  value       = aws_s3_bucket.backup.id
}

output "s3_bucket_arn" {
  description = "S3 bucket ARN"
  value       = aws_s3_bucket.backup.arn
}

output "aws_region" {
  description = "AWS deployment region"
  value       = var.aws_region
}