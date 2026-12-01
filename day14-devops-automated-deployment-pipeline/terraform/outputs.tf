
output "bucket_name" {
  value = aws_s3_bucket.application_storage.id
}

output "bucket_arn" {
  value = aws_s3_bucket.application_storage.arn
}

