output "instance" {
  value = {
    id           = aws_instance.ssm_test.id
    public_ip    = aws_instance.ssm_test.public_ip
    app_endpoint = "http://${aws_instance.ssm_test.public_ip}:${local.instance.allow_access.port}"
  }
}