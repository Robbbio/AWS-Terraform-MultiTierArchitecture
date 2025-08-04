# S3
module "s3bucket" {
  source       = "./modules/s3"
  project_name = var.project_name
  engineer     = var.engineer
  project_code = var.project_code
}

# DB
module "dynamodb" {
  source       = "./modules/dynamodb"
  project_name = var.project_name
  engineer     = var.engineer
  project_code = var.project_code
}