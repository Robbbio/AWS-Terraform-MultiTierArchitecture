module "asg-backend" {
  source = "./modules/asg"
  ami_id = "ami-0e7f9c9fced6cfb10"
  instance_type-asg = "t3.micro"
  user_data-path = file("${path.module}/backend_userdata.sh")
  security_group_ids = [module.sg.sg-private]
  subnet_ids = [module.vpc.private_subnet_ids[2], module.vpc.private_subnet_ids[3]]
  target_group = [module.backend_alb.target_group]
  min_size = 2
  max_size = 4
  desired_capacity = 2
  asg_name = var.project_backend_name
  project_name = var.project_name
  engineer = var.engineer
  project_code = var.project_code
  scale_out_threshold = 40
  scale_in_threshold = 10
  keypair = "Alcaide-FinalProject"
}