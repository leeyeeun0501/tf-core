locals {
  org       = "tf-core"
  project   = "lab03"
  namespace = "${local.org}-${local.project}"

  vpc_id = data.aws_vpc.default.id

  db = {
    name = "app"

    engine            = "mysql"
    engine_version    = "8.4"
    instance_class    = "db.t4g.micro"
    allocated_storage = 20
    storage_type      = "gp3"

    db_name  = "gallery"
    username = "gallery"
    password = var.db_password
    port     = 3306

    subnet_ids          = data.aws_subnets.default.ids
    publicly_accessible = false

    allow_access = {
      cidr_blocks = [data.aws_vpc.default.cidr_block]
    }
  }
}
