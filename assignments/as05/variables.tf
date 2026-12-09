variable "org" {
  type = string
}

variable "project" {
  type = string
}

variable "env" {
  type = string

  validation {
    condition     = contains(["dev", "prod"], var.env)
    error_message = "env는 dev 또는 prod여야 합니다."
  }
}

variable "infra_lt_instance_type" {
  type = string

  validation {
    condition     = contains(["t3.micro", "t3.small"], var.infra_lt_instance_type)
    error_message = "인스턴스 유형은 t3.micro 또는 t3.small이어야 합니다."
  }
}

variable "infra_lt_profile" {
  type = string
}

variable "infra_asg_min_size" {
  type = number
}

variable "infra_asg_max_size" {
  type = number
}

variable "infra_asg_desired_capacity" {
  type = number
}

variable "infra_asg_deploy_version" {
  type = string
}

variable "infra_db_instance_class" {
  type = string
}

variable "infra_db_allocated_storage" {
  type = number
}

variable "infra_db_password" {
  type      = string
  sensitive = true
}