locals {
  org       = "tf-core"
  project   = "as05"
  namespace = local.project

  infra = {
    lb = {
      listener_port     = 80
      health_check_path = "/"
    }
    db = {
      password = var.infra_db_password
      instance_class = "db.t4g.micro"
      allocated_storage = 20
    }
    lt = {
      profile       = "dev"
    }
    asg = {
      min_size         = 1
      max_size         = 2
      desired_capacity = 1
      deploy_version   = "1.1.0"
    }
  }
}