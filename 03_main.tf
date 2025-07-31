# VPC
module "vpc" {
  source               = "./modules/vpc"
  cidr_block           = var.vpc_cidr
  project_name         = var.project_name
  engineer             = var.engineer
  project_code         = var.project_code
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
  default_route        = var.default_route
}

# SG
module "sg" {
  source        = "./modules/sg"
  project_name  = var.project_name
  engineer      = var.engineer
  project_code  = var.project_code
  vpc           = module.vpc.vpc
  vpc_cidr      = module.vpc.vpc_cidr
  default_route = var.default_route
}

# EC2
module "ec2" {
  source                = "./modules/ec2-bastion"
  project_name          = var.project_name
  engineer              = var.engineer
  project_code          = var.project_code
  public_subnet_ids     = module.vpc.public_subnet_ids
  private_subnet_ids    = module.vpc.public_subnet_ids
  sg_bastion            = module.sg.sg-bastion
  ami_id                = var.ami_id
  instance_type-bastion = var.instance_type-bastion
  keypair               = var.keypair
}

# ASG-front
module "asg-frontend" {
  source            = "./modules/asg"
  ami_id            = var.ami_id
  instance_type-asg = var.instance_type-asg
  user_data-path    = templatefile("frontend_userdata.sh", {
    BACKEND_URL     = module.backend_alb.dns_name
  })
  security_group_ids  = [module.sg.sg-public]
  subnet_ids          = [module.vpc.private_subnet_ids[0], module.vpc.private_subnet_ids[1]]
  target_group        = [module.frontend_alb.target_group]
  asg_name            = var.project_frontend_name
  project_name        = var.project_name
  engineer            = var.engineer
  project_code        = var.project_code
  min_size            = var.min_size
  max_size            = var.max_size
  desired_capacity    = var.desired_capacity
  scale_out_threshold = var.scale_out_threshold
  scale_in_threshold  = var.scale_in_threshold
  keypair             = var.keypair
}

# ASG-back
module "asg-backend" {
  source              = "./modules/asg"
  ami_id              = var.ami_id
  instance_type-asg   = var.instance_type-asg
  user_data-path      = file("${path.module}/backend_userdata.sh")
  security_group_ids  = [module.sg.sg-private]
  subnet_ids          = [module.vpc.private_subnet_ids[2], module.vpc.private_subnet_ids[3]]
  target_group        = [module.backend_alb.target_group]
  asg_name            = var.project_backend_name
  project_name        = var.project_name
  engineer            = var.engineer
  project_code        = var.project_code
  min_size            = var.min_size
  max_size            = var.max_size
  desired_capacity    = var.desired_capacity
  scale_out_threshold = var.scale_out_threshold
  scale_in_threshold  = var.scale_in_threshold
  keypair             = var.keypair
}


# ALB-front
module "frontend_alb" {
  source             = "./modules/alb"
  internal           = false
  subnet_ids         = module.vpc.public_subnet_ids
  security_group_ids = [module.sg.sg-frontend_alb]
  vpc                = module.vpc.vpc
  project_name       = var.project_name
  alb_name           = var.project_frontend_name
  engineer           = var.engineer
  project_code       = var.project_code
}

# ALB-back
module "backend_alb" {
  source   = "./modules/alb"
  internal = true
  subnet_ids = [
    module.vpc.private_subnet_ids[0],
    module.vpc.private_subnet_ids[1]
  ]
  security_group_ids = [module.sg.sg-backend_alb]
  vpc                = module.vpc.vpc
  project_name       = var.project_name
  alb_name           = var.project_backend_name
  engineer           = var.engineer
  project_code       = var.project_code
}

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