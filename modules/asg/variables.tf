variable "ami_id" {
  type = string
}

variable "instance_type-asg" {
  type = string
}
variable "project_name"{
  type = string    
}
variable "asg_name"{
  type = string    
}
variable "engineer"{
  type = string    
}

variable "project_code"{
  type = string    
}

variable "security_group_ids" {
  type = list(string)
}

variable "subnet_ids" {
  type = list(string)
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

variable "target_group" {
  type = list(string)
}

variable "user_data-path" {
  type = string
}

variable "scale_out_threshold" {
  type = number
}

variable "scale_in_threshold" {
  type = number
}

variable "keypair" {
  type = string
}
