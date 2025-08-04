variable "ami_id" {
  type = string
}
variable "instance_type-asg" {
  type = string
}
variable "project_name" {
  type = string
}
variable "asg_name" {
  type = string
}
variable "engineer" {
  type = string
}
variable "project_code" {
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
variable "launchtemplate-type" {
  type = string
  default = "instance"
}
variable "comparator-scaleout" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}
variable "comparator-scalein" {
  type    = string
  default = "LessThanOrEqualToThreshold"
}
variable "adjustment-scaleout" {
  type    = number
  default = 1
}
variable "adjustment-scalein" {
  type    = number
  default = -1
}
variable "cooldown" {
  type    = number
  default = 60
}
variable "health-check-type" {
  type    = string
  default = "ELB"
}
variable "health-check-graceperiod" {
  type    = number
  default = 60
}
variable "adjustment-type" {
  type    = string
  default = "ChangeInCapacity"
}
variable "metric-name" {
  type    = string
  default = "CPUUtilization"
}
variable "cloudwatch-namespace" {
  type    = string
  default = "AWS/EC2"
}
variable "cloudwatch-statistic" {
  type    = string
  default = "Average"
}
variable "cloudwatch-period" {
  type    = number
  default = 60
}
variable "cloudwatch-evalperiod" {
  type    = number
  default = 1
}