resource "aws_s3_bucket" "bucket" {

  bucket = "infra-app-${var.env}-bucket"

  tags = {
    Environment = var.env
  }
}