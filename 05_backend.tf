terraform {
  backend "s3" {
    bucket         = "alcaide-finalproject-s3"
    key            = "FinalProj/s3/terraform.tfstate"
    region         = "ap-southeast-1"
    dynamodb_table = "Alcaide-FinalProject-DynamoDB"
    use_lockfile   = true
    encrypt        = true
  }
}
