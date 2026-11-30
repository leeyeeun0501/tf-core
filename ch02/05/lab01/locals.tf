locals {
  org     = "tf-core"
  project = "lab02"

  namespace = "${local.org}-${local.project}"

  iamrole = {
    name = "instance"

    assume_role_policy = jsonencode({
      Version = "2012-10-17",
      Statement = [{
        Effect = "Allow",
        Action = ["sts:AssumeRole"]
        Principal = {
          "Service" : ["ec2.amazonaws.com"]
        }
      }]
    })

    policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  }

  instance = {
    name = "ssm=test"

    ami           = "ami-0c003e98ceffee43e"
    instance_type = var.instance_type

    allow_access = {
      port        = var.service_port
      cidr_blocks = var.cidr_blocks
    }
  }
}