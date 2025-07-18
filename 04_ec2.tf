module "ec2" {
  source = "./modules/ec2-bastion"
  project_name           = var.project_name
  engineer               = var.engineer
  project_code           = var.project_code
  public_subnet_ids      = module.vpc.public_subnet_ids
  private_subnet_ids     = module.vpc.public_subnet_ids
  sg_bastion             = module.sg.sg-bastion
  ami_id                 = "ami-0e7f9c9fced6cfb10"
  instance_type-bastion  = "t2.micro"
  keypair                = "Alcaide-FinalProject"
}

