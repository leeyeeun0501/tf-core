locals {
  org       = "tf-core"
  project   = "as04"
  namespace = local.project

  infra = {
    lb = {
      listener_port     = 80
      health_check_path = "/"
    }

    asg = {
      min_size         = 1
      max_size         = 2
      desired_capacity = 1
    }
  }
}