locals {
  namespace = var.namespace

  subnet = {
    name = "public-a"

    vpc_id = var.vpc_id
  }
}