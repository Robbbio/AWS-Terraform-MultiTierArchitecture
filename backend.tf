terraform {
  backend "s3" {
    bucket = "s3-bucket"
    key = "FinalProj/s3/terraform.tfstate"
    region = "ap-southeast-1"
    dynamodb_table = "value"
    encrypt = true
  }
}