resource "aws_dynamodb_table" "dynamodb" {
  name = "Alcaide-Terraform-Statelock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
  tags = {
    Name        = "${var.project_name}-dynamodb"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}

