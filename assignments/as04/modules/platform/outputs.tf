output "alb" {
  value = {
    app = {
      dns_name          = aws_lb.this.dns_name
      security_group_id = aws_security_group.alb.id
    }
  }
}

output "target_group" {
  value = {
    app = {
      arn = aws_lb_target_group.this.arn
    }
  }
}

output "iam_instance_profile" {
  value = {
    instance = {
      name = aws_iam_instance_profile.this.name
    }
  }
}