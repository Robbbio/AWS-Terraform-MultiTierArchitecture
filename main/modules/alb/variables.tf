variable "alb_name" {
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

variable "lb-type" {
  type = string
  default = "application"
}
variable "port-http" {
  type = number
  default = 80
}

variable "protocol-http" {
  type = string
  default = "HTTP"
}

variable "lb_listener-action_type" {
  type = string
  default = "forward"
}

variable "dereg-delay" {
  type = number
  default = 30
}