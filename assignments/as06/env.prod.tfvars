env = "prod"

infra_lt_instance_type = "t3.small"
infra_lt_profile       = "dev"

infra_asg_min_size         = 2
infra_asg_max_size         = 4
infra_asg_desired_capacity = 2
infra_asg_deploy_version   = "1.1.0"

infra_db_instance_class    = "db.t4g.micro"
infra_db_allocated_storage = 20