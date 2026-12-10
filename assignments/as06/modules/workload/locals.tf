locals {
  namespace = var.namespace

  vpc_id = var.vpc_id

  asg = {
    name = "app"

    min_size         = var.asg_min_size
    max_size         = var.asg_max_size
    desired_capacity = var.asg_desired_capacity

    vpc_zone_identifier = var.asg_vpc_zone_identifier
    target_group_arns   = var.asg_target_group_arns

    health_check_type         = "ELB"
    health_check_grace_period = 400

    instance_refresh = {
      strategy = "Rolling"

      preferences = {
        min_healthy_percentage = 100
        max_healthy_percentage = 200
        instance_warmup        = 60
      }
    }

    deploy_version = var.asg_deploy_version

  }

  lt = {
    name = "app"

    image_id      = data.aws_ami.amazon_linux.id
    instance_type = var.lt_instance_type

    user_data = base64encode(templatefile("${path.module}/templates/user_data.sh.tpl", {
      profile     = var.lt_user_data_profile
      server_port = 8080
      was_port    = 8081
    }))

    allow_access = {
      port               = 8080
      security_group_ids = var.lt_allow_access_security_group_ids
    }
  }
}