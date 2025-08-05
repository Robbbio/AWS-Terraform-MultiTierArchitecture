variable "project_name" {
  type = string
}

variable "engineer" {
  type = string
}

variable "project_code" {
  type = string
}

variable "default_route" {
  type = string
}

variable "port-ssh" {
  type = number
  default = 22
}
variable "port-all" {
  type = number
  default = 0
}
variable "port-http" {
  type = number
  default = 80
}
variable "protocol-tcp" {
  type = string
  default = "tcp"
}
variable "protocol-all" {
  type = string
  default = "-1"
}

variable "vpc" {}
variable "vpc_cidr" {}