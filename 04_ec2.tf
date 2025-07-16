module "vpc" {
  source = "./modules/ec2"
  project_name           = var.project_name
  engineer               = var.engineer
  project_code           = var.project_code
  public_subnet_ids      = module.vpc.public_subnet_ids
  private_subnet_ids     = module.vpc.public_subnet_ids
  ami_id                 = "ami-0e7f9c9fced6cfb10"
  instance_type-bastion  = "t2.micro"
  keypair                = "Alcaide-FinalProject"
  #my_ip                  = "110.235.160.192"
}