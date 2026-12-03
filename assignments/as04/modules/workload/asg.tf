resource "aws_security_group" "instance" {
  name   = "${local.namespace}-sg-instance-${local.instance_name}"
  vpc_id = var.vpc_id

  ingress {
    from_port       = var.service_port
    to_port         = var.service_port
    protocol        = "tcp"
    security_groups = [var.alb_security_group_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-instance-${local.instance_name}"
  }
}

resource "aws_launch_template" "this" {
  name                   = "${local.namespace}-lt-${local.instance_name}"
  image_id               = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.instance.id]
  user_data              = local.user_data_base64

  iam_instance_profile {
    name = var.instance_profile_name
  }

  metadata_options {
    http_tokens = "required"
  }

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "${local.namespace}-instance-${local.instance_name}"
    }
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(var.common_tags, {
      Name = "${local.namespace}-ebs-${local.instance_name}"
    })
  }

  tags = {
    Name = "${local.namespace}-lt-${local.instance_name}"
  }
}

resource "aws_autoscaling_group" "this" {
  name                = "${local.namespace}-asg-${local.instance_name}"
  min_size            = var.asg_min_size
  max_size            = var.asg_max_size
  desired_capacity    = var.asg_desired_capacity
  vpc_zone_identifier = var.private_subnet_ids
  target_group_arns   = [var.target_group_arn]

  health_check_type         = "ELB"
  health_check_grace_period = 900

  launch_template {
    id      = aws_launch_template.this.id
    version = aws_launch_template.this.latest_version
  }

  tag {
    key                 = "Name"
    value               = "${local.namespace}-asg-${local.instance_name}"
    propagate_at_launch = false
  }

  tag {
    key                 = "Organization"
    value               = var.common_tags.Organization
    propagate_at_launch = true
  }

  tag {
    key                 = "Project"
    value               = var.common_tags.Project
    propagate_at_launch = true
  }

  tag {
    key                 = "ManagedBy"
    value               = var.common_tags.ManagedBy
    propagate_at_launch = true
  }
}