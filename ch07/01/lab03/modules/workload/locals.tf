locals {
  namespace = var.namespace

  # secret_string은 전체가 sensitive 값이다
  secret = jsondecode(data.aws_secretsmanager_secret_version.db.secret_string)

  # 비밀이 아닌 접속 정보는 nonsensitive()로 풀고, 비밀번호만 sensitive로 유지한다
  lt = {
    user_data = {
      db_port     = nonsensitive(local.secret.port)
      db_name     = nonsensitive(local.secret.db_name)
      db_username = nonsensitive(local.secret.username)
      db_password = local.secret.password
    }
  }
}