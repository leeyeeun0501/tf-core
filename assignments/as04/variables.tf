variable "instance_type" {
  type    = string
  default = "t3.small"

  validation {
    condition     = contains(["t3.micro", "t3.small"], var.instance_type)
    error_message = "instance_type은 t3.micro 또는 t3.small이어야 합니다."
  }
}

variable "service_port" {
  type    = number
  default = 8080

  validation {
    condition     = var.service_port >= 1 && var.service_port <= 65535
    error_message = "service_port는 1부터 65535 사이여야 합니다."
  }
}

variable "infra_db_password" {
  type      = string
  sensitive = true

  validation {
    condition     = length(var.infra_db_password) >= 8
    error_message = "db_password는 8자 이상이어야 합니다."
  }
}
