# Alcaide-FinalProject
Terraform AWS Infrastructure Setup

This project provisions a complete AWS infrastructure using Terraform, including:

- VPC with public and private subnets across two AZs
- Internet Gateway, NAT Gateway
- Bastion host (t2.micro)
- Auto Scaling Groups for frontend and backend (t3.micro)
- Application Load Balancers (Frontend: Internet-facing, Backend: Internal)
- S3 + DynamoDB for Terraform remote state and state locking
- Security Groups for ALBs, EC2s, and Bastion host