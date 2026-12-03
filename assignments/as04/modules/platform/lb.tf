resource "aws_security_group" "alb" {
  name   = "${local.namespace}-sg-alb"
  vpc_id = var.vpc_id

  ingress {
    from_port   = var.listener_port
    to_port     = var.listener_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-alb"
  }
}

resource "aws_lb" "this" {
  name               = "${local.namespace}-alb-${local.alb.name}"
  internal           = false
  load_balancer_type = "application"
  subnets            = var.lb_subnet_ids
  security_groups    = [aws_security_group.alb.id]

  tags = {
    Name = "${local.namespace}-alb-${local.alb.name}"
  }
}

resource "aws_lb_target_group" "this" {
  name        = "${local.namespace}-tg-${local.target_group.name}"
  port        = var.target_port
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = var.vpc_id

  health_check {
    path     = var.health_check_path
    protocol = "HTTP"
    port     = "traffic-port"
    matcher  = "200-399"
  }

  tags = {
    Name = "${local.namespace}-tg-${local.target_group.name}"
  }
}

resource "aws_lb_listener" "this" {
  load_balancer_arn = aws_lb.this.arn
  port              = var.listener_port
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.this.arn
  }
}