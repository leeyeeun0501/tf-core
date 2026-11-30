output "instance_ssm_test" {
  value = {
    (local.instance.name) = {
      id        = aws_instance.ssm_test.id
      public_ip = aws_instance.ssm_test.public_ip
    }
  }
}

output "sg" {
  value = {
    id   = aws_security_group.instance.id
    name = aws_security_group.instance.name
  }
}