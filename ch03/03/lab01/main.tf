resource "aws_security_group" "this" {
  name = "${local.namespace}-sg-this-v2"

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-this"
  }
  lifecycle {
    # prevent_destroy = true
  }
}

resource "aws_security_group" "that" {
  name = "${local.namespace}-sg-that"

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-that"
  }

  lifecycle {
    ignore_changes        = [tags]
    create_before_destroy = true
    replace_triggered_by  = [aws_security_group.this]
  }
}