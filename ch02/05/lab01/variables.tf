variable "instance_type" {
  type    = string
  default = "t3.small"

  validation {
    condition     = contains(["t3.micro", "t3+.small"], var.instance_type)
    error_message = "instance type은 3t.micro,  t3.small 중에 하나여야 합니다."

  }
}

variable "service_port" {
  type    = string
  default = 80

  validation {
    condition     = 0 < var.service_port && var.service_port < 65535
    error_message = "port는 0에서 65535 사이의 정수여야 합니다."
  }
}

variable "cidr_blocks" {
  type    = list(string)
  default = ["127.0.0.0/32"]

  validation {
    condition     = length(var.cidr_blocks) > 0
    error_message = "cidr block은 최소 1개 cidr를 포함해야 합니다."
  }
}