resource "aws_security_group" "sg-asg" {
  description = "Allow SSH from Bastion Host"
  vpc_id = module.vpc.vpc.id
  
  ingress = {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    security_groups = [aws_security_group.sg-bastion.id]
  }
  egress = {
    from_port = 80
    to_port = 80
    protocol = "-1"
    cidr_block = "0.0.0.0/0"
  }

  tags = {
    Name = "${var.project_name}-sg-asg"
    Engineer = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_security_group" "sg-bastion" {
  description = "Allow SSH from any IP"
  vpc_id = module.vpc.vpc.id

  ingress = {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_block = "0.0.0.0/0"
  }
  egress = {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_block = "0.0.0.0/0"
  }

  tags = {
    Name = "${var.project_name}-sg-bastion"
    Engineer = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_security_group" "sg-frontend_alb" {
    vpc_id = module.vpc.vpc.id

    ingress = {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_block = "0.0.0.0/0"
    }

    egress = {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_block = "0.0.0.0/0"
  } 

  tags = {
    Name = "${var.project_name}-sg-frontend_alb"
    Engineer = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_security_group" "sg-backend_alb" {
    vpc_id = module.vpc.vpc.id

    ingress = {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_block = module.vpc.vpc_cidr
    }

    egress = {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_block = "0.0.0.0/0"
  } 

  tags = {
    Name = "${var.project_name}-sg-backend_alb"
    Engineer = var.engineer
    ProjectCode = var.project_code
  }
}