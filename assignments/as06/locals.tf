locals {
  org         = var.org
  project     = var.project
  environment = var.env
  namespace   = "${local.project}-${local.environment}"

  infra = {
    db = {
      instance_class    = var.infra_db_instance_class
      allocated_storage = var.infra_db_allocated_storage
    }

    lt = {
      profile = var.infra_lt_profile
    }

    asg = {
      min_size         = var.infra_asg_min_size
      max_size         = var.infra_asg_max_size
      desired_capacity = var.infra_asg_desired_capacity
      deploy_version   = var.infra_asg_deploy_version
    }
  }
}