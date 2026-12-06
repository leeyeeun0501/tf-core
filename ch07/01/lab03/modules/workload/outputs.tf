output "lt_user_data_db_nonsensitive" {
  value = {
    db_port     = nonsensitive(local.secret.port)
    db_name     = nonsensitive(local.secret.db_name)
    db_username = nonsensitive(local.secret.username)
  }
  sensitive = false
}

output "lt_user_data_db_sensitive" {
  value = {
    db_password = local.secret.password
  }
  sensitive = true
}