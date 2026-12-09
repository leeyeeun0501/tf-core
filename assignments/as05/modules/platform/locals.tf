locals {
  namespace = var.namespace

  vpc_id = var.vpc_id

  iamrole = {
    name = "instance"

    assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json
    policy_arn         = data.aws_iam_policy.ssm_instance_core.arn
  }

  lb = {
    name = "app"

    internal           = false
    load_balancer_type = "application"
    subnets            = var.lb_subnets

    listener = {
      port        = 80
      protocol    = "HTTP"
      cidr_blocks = ["0.0.0.0/0"]
    }

    target_group = {
      port        = 8080
      protocol    = "HTTP"
      target_type = "instance"

      health_check = {
        enabled             = true
        port                = 8080
        protocol            = "HTTP"
        path                = "/"
        healthy_threshold   = 3
        unhealthy_threshold = 3
        timeout             = 5
        interval            = 30
      }
    }
  }

  db = {
    name = "app"

    engine            = "mysql"
    engine_version    = "8.4"
    instance_class    = var.db_instance_class
    allocated_storage = var.db_allocated_storage
    storage_type      = "gp3"

    db_name  = "petclinic"
    username = "petclinic_app"
    password = var.db_password
    port     = 3306

    subnet_ids          = var.db_subnet_ids
    publicly_accessible = false

    allow_access = {
      cidr_blocks = var.db_allow_access_cidr_blocks
    }
  }
}
