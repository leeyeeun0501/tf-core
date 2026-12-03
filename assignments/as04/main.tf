module "network" {
  source = "./modules/network"

  namespace = local.namespace
}

module "platform" {
  source = "./modules/platform"

  namespace = local.namespace
  vpc_id    = module.network.vpc["main"].id

  lb_subnet_ids = [
    module.network.subnet["public-a"].id,
    module.network.subnet["public-b"].id,
  ]

  listener_port     = local.infra.lb.listener_port
  target_port       = var.service_port
  health_check_path = local.infra.lb.health_check_path
}

module "workload" {
  source = "./modules/workload"

  namespace = local.namespace
  vpc_id    = module.network.vpc["main"].id

  private_subnet_ids = [
    module.network.subnet["private-a"].id,
    module.network.subnet["private-b"].id,
  ]

  alb_security_group_id = module.platform.alb["app"].security_group_id
  target_group_arn      = module.platform.target_group["app"].arn
  instance_profile_name = module.platform.iam_instance_profile["instance"].name

  service_port         = var.service_port
  instance_type        = var.instance_type
  asg_min_size         = local.infra.asg.min_size
  asg_max_size         = local.infra.asg.max_size
  asg_desired_capacity = local.infra.asg.desired_capacity

  common_tags = {
    Organization = local.org
    Project      = local.project
    ManagedBy    = "Terraform"
  }
}