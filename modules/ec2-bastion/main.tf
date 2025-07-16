# EC2 Bastion Host
resource "aws_instance" "ec2-bastion" {
  ami = var.ami_id
  instance_type = var.instance_type-bastion
  subnet_id = module.vpc.public_subnet_ids[0].id
  associate_public_ip_address = true
  vpc_security_group_ids = module.sg.sg-bastion.id

  tags = {
    Name = "${var.project_name}-ec2"
    Engineer = var.engineer
    ProjectCode = var.project_code
  }
}
