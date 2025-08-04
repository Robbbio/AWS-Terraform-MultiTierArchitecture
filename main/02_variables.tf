variable "region" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "public_subnet_cidrs" {
  type = list(string)
}
variable "project_frontend_name" {
  type = string
}

variable "project_backend_name" {
  type = string
}

variable "private_subnet_cidrs" {
  type = list(string)
}

variable "availability_zones" {
  type = list(string)
}

variable "ami_id" {
  type = string
}

variable "instance_type-bastion" {
  type = string
}

variable "instance_type-asg" {
  type = string
}

variable "project_name" {
  type = string
}

variable "engineer" {
  type = string
}

variable "project_code" {
  type = string
}

variable "min_size" {
  type = number
}

variable "max_size" {
  type = number
}

variable "desired_capacity" {
  type = number
}

variable "scale_out_threshold" {
  type = number
}

variable "scale_in_threshold" {
  type = number
}

variable "default_route" {
  type = string
}

variable "keypair" {
  type = string
}

