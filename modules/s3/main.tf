resource "aws_s3_bucket" "s3-bucket" {
  bucket = "${var.project_name}-s3bucket"

  tags = {
    Name        = "${var.project_name}-s3bucket"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_s3_bucket_versioning" "versioning_example" {
  bucket = aws_s3_bucket.s3-bucket.id
  versioning_configuration {
    status = "Enabled"
  }
  
}

resource "aws_s3_bucket_acl" "example" {
  bucket = aws_s3_bucket.s3-bucket.id
  acl    = "private"
  
}