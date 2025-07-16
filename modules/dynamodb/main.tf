resource "aws_dynamodb_table" "dynamodb" {
  name = "Terraform Statelock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "Lock"

  attribute {
    name = "Lock"
    type = "S"
  }
  tags = {
    Name        = "${var.project_name}-s3bucket"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}