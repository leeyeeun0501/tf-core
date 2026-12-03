output "asg" {
  value = {
    app = {
      name = aws_autoscaling_group.this.name
    }
  }
}