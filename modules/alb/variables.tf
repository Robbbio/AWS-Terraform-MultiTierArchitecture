variable "alb_name" {
  type = string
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

variable "internal" {
  type = bool
}

variable "security_group_ids" {
  type = list(string)
}

variable "subnet_ids" {
  type = list(string)
}

variable "vpc" {
  type = string
}