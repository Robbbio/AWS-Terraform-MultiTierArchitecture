resource "aws_security_group" "sg-bastion" {
  name        = "bastion"
  description = "Allow SSH from any IP"
  vpc_id      = var.vpc

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.default_route]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.default_route]
  }

  tags = {
    Name        = "${var.project_name}-sg-bastion"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_security_group" "sg-frontend_alb" {
  name   = "frontend_alb"
  description = "Allow traffic from internet"
  vpc_id = var.vpc

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.default_route]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.default_route]
  }

  tags = {
    Name        = "${var.project_name}-sg-frontend_alb"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_security_group" "sg-backend_alb" {
  name   = "backend_alb"
  description = "Allow traffic from frontend ALB"
  vpc_id = var.vpc

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.sg-public.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.default_route]
  }

  tags = {
    Name        = "${var.project_name}-sg-backend_alb"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_security_group" "sg-public" {
  name   = "public"
  description = "Allow SSH from bastion, traffic from frontend ALB"
  vpc_id = var.vpc

  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.sg-bastion.id]
  }

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.sg-frontend_alb.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.default_route]
  }

  tags = {
    Name        = "${var.project_name}-sg-public"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_security_group" "sg-private" {
  name   = "private"
  description = "Allow SSH from bastion, traffic from backend ALB"
  vpc_id = var.vpc

  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.sg-bastion.id]
  }

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.sg-backend_alb.id]

  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.default_route]
  }

  tags = {
    Name        = "${var.project_name}-sg-private"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}