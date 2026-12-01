module "vpc" {
  source = "./modules/vpc"

  namespace = local.namespace
}

module "subnet" {
  source = "./modules/subnet"

  namespace = local.namespace

  vpc_id = module.vpc.id
}
