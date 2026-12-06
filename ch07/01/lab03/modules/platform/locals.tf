locals {
  namespace = var.namespace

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
    port     = 3306

    subnet_ids          = data.aws_subnets.default.ids
    publicly_accessible = false

    allow_access = {
      cidr_blocks = [data.aws_vpc.default.cidr_block]
    }

    # 비밀번호 생성 규칙. RDS는 / @ " 공백을 비밀번호에 허용하지 않는다
    gen_password_rule = {
      length           = 20
      special          = true
      override_special = "!#$%^&*()-_=+"
    }

    secret = {
      # 실습용: destroy 즉시 삭제한다. 기본값(30일)이면 같은 이름으로 다시 생성할 수 없다
      recovery_window_in_days = 0
    }
  }

}