output "sg-bastion" {
  value = aws_security_group.sg-bastion
}

output "sg-public" {
  value = aws_security_group.sg-public.id
}

output "sg-private" {
  value = aws_security_group.sg-private.id
}

output "sg-frontend_alb" {
  value = aws_security_group.sg-frontend_alb.id
}

output "sg-backend_alb" {
  value = aws_security_group.sg-backend_alb.id
}