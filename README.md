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

terraform init
terraform plan
terraform import module.s3bucket.aws_s3_bucket.alcaide-finalproject-s3 alcaide-finalproject-s3      #S3 already owned by you
terraform apply

scp -i Alcaide-FinalProject.pem Alcaide-FinalProject.pem ec2-user@<bastion-ip>:~                    #Keypair to Bastion (Allow SSH from Bastion to Private Instances)
ssh to Bastion
chmod 400 "Alcaide-FinalProject.pem"
ssh to private instance

yes > /dev/null &                                                                                   #CPU load
sudo yum install stress
stress --cpu 8 --timeout 900

aws autoscaling set-instance-health --instance-id "i-instanceid" --health-status "Unhealthy"        #Unhealthy Instance

sudo lsof -i:80                                                                                     #Unhealthy Instance
sudo kill -9 <pid>