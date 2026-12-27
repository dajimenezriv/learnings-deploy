locals {
  # Bump to rotate. 
  db_password_version = 2
}

ephemeral "random_password" "db" {
  length  = 32
  special = false
}

resource "aws_db_instance" "db" {
  identifier          = "learnings"
  engine              = "postgres"
  engine_version      = "18"
  instance_class      = "db.t4g.micro"
  allocated_storage   = 20
  db_name             = "ddd"
  username            = "ddd"
  password_wo         = ephemeral.random_password.db.result
  password_wo_version = local.db_password_version
  skip_final_snapshot = true
}

resource "aws_secretsmanager_secret" "db" {
  name                    = "learnings/db"
  recovery_window_in_days = 0
}

resource "aws_secretsmanager_secret_version" "db" {
  secret_id = aws_secretsmanager_secret.db.id
  secret_string_wo = jsonencode({
    username = aws_db_instance.db.username
    password = ephemeral.random_password.db.result
    host     = aws_db_instance.db.address
    port     = aws_db_instance.db.port
    dbname   = aws_db_instance.db.db_name
  })
  secret_string_wo_version = local.db_password_version
}

resource "aws_s3_bucket" "loki" {
  bucket = "loki"
}
