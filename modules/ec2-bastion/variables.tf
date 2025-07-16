variable "ami_id" {
  type = string
}

variable "instance_type-bastion" {
  type = string
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "private_subnet_ids" {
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

variable "keypair" {
  type = string
}

# variable "my_ip" {
#   type = string
# }

