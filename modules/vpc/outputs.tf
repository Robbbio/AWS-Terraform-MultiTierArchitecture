output "vpc" {
  value = aws_vpc.vpc.id
}

output "public_subnet_ids" {
  value = aws_subnet.publicsubnet[*].id
}

output "private_subnet_ids" {
  value = aws_subnet.privatesubnet[*].id
}

output "vpc_cidr" {
  value = var.cidr_block
}