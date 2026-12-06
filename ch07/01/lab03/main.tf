module "workload" {
  source = "./modules/workload"

  namespace = local.namespace

  db_secret_arn        = module.platform.db.secret_arn
  db_secret_version_id = module.platform.db.secret_version_id
}

module "platform" {
  source = "./modules/platform"

  namespace = local.namespace
}
