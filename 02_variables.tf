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

variable "project_name"{
  type = string    
}

variable "engineer"{
  type = string    
}

variable "project_code"{
  type = string    
}

