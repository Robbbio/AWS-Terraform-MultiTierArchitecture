output "loadbalancer" {
  value = aws_lb.loadbalancer.arn
}

output "target_group" {
  value = aws_lb_target_group.load_balancer.arn
}