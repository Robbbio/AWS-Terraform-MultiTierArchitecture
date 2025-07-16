module "asg-frontend" {
  source = "./modules/asg"
  ami_id = "ami-0e7f9c9fced6cfb10"
  instance_type-asg = "t3.micro"
  user_data-path = "${path.module}/frontend_userdata.sh"
  security_group_ids = module.sg.sg-asg
  subnet_ids = module.vpc.private_subnet_ids
  target_group = module.alb.target_group
  min_size = 2 
  max_size = 2
  desired_capacity = 2
  project_name = var.project_name
  engineer = var.engineer
  project_code = var.project_code
  scale_out_threshold = 40
  scale_in_threshold = 10
}