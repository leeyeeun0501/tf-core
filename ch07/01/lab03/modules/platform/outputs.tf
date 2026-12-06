output "db" {
  value = {
    secret_arn        = aws_secretsmanager_secret.db.arn
    secret_version_id = aws_secretsmanager_secret_version.db.version_id
  }
}

output "db_password" {
  value     = random_password.db.result
  sensitive = true
}