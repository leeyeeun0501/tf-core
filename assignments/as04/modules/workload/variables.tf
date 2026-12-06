variable "namespace" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "asg_vpc_zone_identifier" {
  type = list(string)
}

variable "asg_target_group_arns" {
  type = list(string)
}

variable "asg_deploy_version" {
  type = string
}

variable "lt_allow_access_security_group_ids" {
  type = list(string)
}

variable "lt_iam_instance_profile_name" {
  type = string
}