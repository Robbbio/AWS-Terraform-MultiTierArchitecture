module "asg-frontend" {
  source = "./modules/asg"
  ami_id = "ami-0e7f9c9fced6cfb10"
  instance_type-asg = "t3.micro"
  user_data-path = templatefile("frontend_userdata.sh", {
    BACKEND_URL = module.backend_alb.dns_name
  })
  security_group_ids = [module.sg.sg-public]
  subnet_ids = [module.vpc.private_subnet_ids[0], module.vpc.private_subnet_ids[1]]
  target_group = [module.frontend_alb.target_group]
  min_size = 2 
  max_size = 4
  desired_capacity = 2
  asg_name = var.project_frontend_name
  project_name = var.project_name
  engineer = var.engineer
  project_code = var.project_code
  scale_out_threshold = 40
  scale_in_threshold = 10
  keypair = "Alcaide-FinalProject"
}