# S3 Bucket
# resource "aws_s3_bucket" "alcaide-finalproject-s3" {
#   bucket = "alcaide-finalproject-s3"

#   tags = {
#     Name        = "alcaide-finalproject-s3"
#     Engineer    = var.engineer
#     ProjectCode = var.project_code
#   }
# }

# resource "aws_s3_bucket_versioning" "versioning_example" {
#   bucket = aws_s3_bucket.alcaide-finalproject-s3.id

#   versioning_configuration {
#     status = "Enabled"
#   }
# }

# resource "aws_s3_bucket_public_access_block" "block" {
#   bucket = aws_s3_bucket.alcaide-finalproject-s3.id

#   block_public_acls       = true
#   block_public_policy     = true
#   ignore_public_acls      = true
#   restrict_public_buckets = true
# }
