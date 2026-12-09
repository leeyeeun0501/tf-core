module "workload" {
  source    = "./modules/workload"
  namespace = local.namespace

  vpc_id = module.network.vpc.id

  asg_vpc_zone_identifier = [module.network.subnet["private-a"].id, module.network.subnet["private-b"].id]
  asg_target_group_arns   = [module.platform.lb.target_group_arn]
  asg_deploy_version      = local.infra.asg.deploy_version
  asg_min_size            = local.infra.asg.min_size
  asg_max_size            = local.infra.asg.max_size
  asg_desired_capacity    = local.infra.asg.desired_capacity

  lt_iam_instance_profile_name        = module.platform.iam_instance_profile
  lt_allow_access_security_group_ids  = [module.platform.lb.security_group_id]
  lt_instance_type                    = var.instance_type
  lt_user_data_profile                = local.infra.lt.profile
}

module "platform" {
  source    = "./modules/platform"
  namespace = local.namespace

  vpc_id     = module.network.vpc.id
  lb_subnets = [module.network.subnet["public-a"].id, module.network.subnet["public-b"].id]

  db_subnet_ids               = [module.network.subnet["private-a"].id, module.network.subnet["private-b"].id]
  db_allow_access_cidr_blocks = [module.network.subnet["private-a"].cidr_block, module.network.subnet["private-b"].cidr_block]
  db_password                 = var.infra_db_password
  db_instance_class           = local.infra.db.instance_class
  db_allocated_storage        = local.infra.db.allocated_storage
}

module "network" {
  source    = "./modules/network"
  namespace = local.namespace
}