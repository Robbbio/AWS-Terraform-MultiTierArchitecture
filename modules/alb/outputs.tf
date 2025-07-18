output "loadbalancer" {
  value = aws_lb.loadbalancer.arn
}

output "target_group" {
  value = aws_lb_target_group.target_group.arn
}

output "dns_name" {
  value = aws_lb.loadbalancer.dns_name
}

