output "instance_id" {
  value = aws_instance.ssm_test.id
}

output "instance_public_ip" {
  value = aws_instance.ssm_test.public_ip
}

output "sg_instance_id" {
  value = aws_security_group.instance.id
}

output "sg_instance_name" {
  value = aws_security_group.instance.name
}