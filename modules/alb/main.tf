resource "aws_lb" "loadbalancer" {
  name = "${var.project_name}-lb"
  internal = var.internal
  load_balancer_type = "application"
  security_groups    = var.security_group_ids
  subnets            = var.subnet_ids

  tags = {
    Name = "${var.project_name}-lb"
    Engineer = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_lb_target_group" "target_group" {
  name     = "${var.project_name}-lb-targetgroup"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc

  tags = {
    Name = "${var.project_name}-lb-targetgroup"
    Engineer = var.engineer
    ProjectCode = var.project_code
  }
}

resource "aws_lb_listener" "loadbalancer" {
  load_balancer_arn = aws_lb.loadbalancer.arn
  port              = 80
  protocol          = "HTTP"
  
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.loadbalancer.arn
  }
}