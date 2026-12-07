output "instance" {
  value = {
    id = aws_instance.this.id
  }
}

output "sg" {
  value = {
    id = aws_security_group.this.id
  }
}