variable "namespace" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "lb_subnet_ids" {
  type = list(string)
}

variable "listener_port" {
  type = number
}

variable "target_port" {
  type = number
}

variable "health_check_path" {
  type = string
}