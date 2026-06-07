output "bucket_name" {
  value = aws_s3_bucket.bucket.bucket
}

output "dynamodb_name" {
  value = aws_dynamodb_table.table.name
}