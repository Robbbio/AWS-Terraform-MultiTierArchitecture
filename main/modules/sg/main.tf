resource "aws_security_group" "sg-bastion" {
  name        = "bastion"
  description = "Allow SSH from any IP"
  vpc_id      = var.vpc

  ingress {
    from_port   = var.port-ssh
    to_port     = var.port-ssh
    protocol    = var.protocol-tcp
    cidr_blocks = [var.default_route]
  }
  egress {
    from_port   = var.port-all
    to_port     = var.port-all
    protocol    = var.protocol-all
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
  vpc_id = var.vpc

  ingress {
    from_port   = var.port-http
    to_port     = var.port-http
    protocol    = var.protocol-tcp
    cidr_blocks = [var.default_route]
  }

  egress {
    from_port   = var.port-all
    to_port     = var.port-all
    protocol    = var.protocol-all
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
  vpc_id = var.vpc

  ingress {
    from_port       = var.port-http
    to_port         = var.port-http
    protocol        = var.protocol-tcp
    security_groups = [aws_security_group.sg-public.id]
  }

  egress {
    from_port   = var.port-all
    to_port     = var.port-all
    protocol    = var.protocol-all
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
  vpc_id = var.vpc

  ingress {
    from_port       = var.port-ssh
    to_port         = var.port-ssh
    protocol        = var.protocol-tcp
    security_groups = [aws_security_group.sg-bastion.id]
  }

  ingress {
    from_port       = var.port-http
    to_port         = var.port-http
    protocol        = var.protocol-tcp
    security_groups = [aws_security_group.sg-frontend_alb.id]
  }

  egress {
    from_port   = var.port-all
    to_port     = var.port-all
    protocol    = var.protocol-all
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
  vpc_id = var.vpc

  ingress {
    from_port       = var.port-ssh
    to_port         = var.port-ssh
    protocol        = var.protocol-tcp
    security_groups = [aws_security_group.sg-bastion.id]
  }

  ingress {
    from_port       = var.port-http
    to_port         = var.port-http
    protocol        = var.protocol-tcp
    security_groups = [aws_security_group.sg-backend_alb.id]

  }

  egress {
    from_port   = var.port-all
    to_port     = var.port-all
    protocol    = var.protocol-all
    cidr_blocks = [var.default_route]
  }

  tags = {
    Name        = "${var.project_name}-sg-private"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}