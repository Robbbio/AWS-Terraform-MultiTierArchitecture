module "backend_alb" {
  source = "./modules/alb"
  internal = true
  subnet_ids =  [
    module.vpc.private_subnet_ids[0],
    module.vpc.private_subnet_ids[1]
  ]
  security_group_ids = [module.sg.sg-backend_alb]
  vpc = module.vpc.vpc
  project_name = var.project_name
  alb_name = var.project_backend_name
  engineer = var.engineer
  project_code = var.project_code
}


