output "db" {
  value = {
    (local.db.name) = {
      address  = aws_db_instance.this.address
      port     = aws_db_instance.this.port
      db_name  = aws_db_instance.this.db_name
      username = aws_db_instance.this.username
    }
  }
}

output "sg" {
  value = {
    id = aws_security_group.db_app.id
  }
}

output "jdbc_url" {
  value = "jdbc:${local.db.engine}://${aws_db_instance.this.address}:${aws_db_instance.this.port}/${aws_db_instance.this.db_name}"
}
