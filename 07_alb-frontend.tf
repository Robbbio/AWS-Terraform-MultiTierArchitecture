module "frontend_alb" {
  source = "./modules/alb"
  internal = false
  subnet_ids = module.vpc.public_subnet_ids
  security_group_ids = module.sg.sg-alb
  vpc = module.vpc.vpc
  project_name = var.project_name
  engineer = var.engineer
  project_code = var.project_code
}