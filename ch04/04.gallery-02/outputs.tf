output "instance" {
  value = {
    (local.instance.name) = {
      id        = aws_instance.spring.id
      public_ip = aws_instance.spring.public_ip
    }
  }
}

output "app_endpoint" {
  value = "http://${aws_instance.spring.public_ip}:${local.instance.allow_access.port}"
}