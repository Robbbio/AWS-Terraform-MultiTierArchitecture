resource "aws_lb" "loadbalancer" {
  name               = "${var.alb_name}-lb"
  internal           = var.internal
  load_balancer_type = var.lb-type
  security_groups    = var.security_group_ids
  subnets            = var.subnet_ids

  tags = {
    Name        = "${var.project_name}-lb"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_lb_target_group" "target_group" {
  name     = "${var.alb_name}-tg"
  port     = var.port-http
  protocol = var.protocol-http
  vpc_id   = var.vpc
  deregistration_delay = var.dereg-delay

  tags = {
    Name        = "${var.project_name}-lb-targetgroup"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_lb_listener" "loadbalancer-listener" {
  load_balancer_arn = aws_lb.loadbalancer.arn
  port              = var.port-http
  protocol          = var.protocol-http

  default_action {
    type             = var.lb_listener-action_type
    target_group_arn = aws_lb_target_group.target_group.arn
  }

  tags = {
    Name        = "${var.project_name}-lblistener"
    Engineer    = var.engineer
    ProjectCode = var.project_code
  }
}