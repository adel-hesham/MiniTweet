resource "aws_secretsmanager_secret" "rabbitmq" {
  name                    = "${var.cluster_name}-${var.environment}-rabbitmq-secret"
  description             = "RabbitMQ admin credentials"
  recovery_window_in_days = 0
  tags = {
    Environment = "${var.environment}"
    ManagedBy   = "terraform"
  }
}

# 3. The value (JSON so one secret holds several fields)
resource "aws_secretsmanager_secret_version" "rabbitmq" {
  secret_id = aws_secretsmanager_secret.rabbitmq.id

  secret_string = jsonencode({
    username   = var.rabbitmq_username
    password   = var.rabbitmq_password
    jwt_secret = var.jwt_secret
  })
}







resource "aws_secretsmanager_secret" "rds" {
  name                    = "${var.cluster_name}-${var.environment}-rds-secret"
  description             = "RDS PostgreSQL master credentials"
  recovery_window_in_days = 0

  tags = {
    Environment = "${var.environment}"
    ManagedBy   = "terraform"
  }
}



# 4. The value (after the DB exists, so it can include the host)
resource "aws_secretsmanager_secret_version" "rds" {
  secret_id = aws_secretsmanager_secret.rds.id

  secret_string = jsonencode({
    username = var.db_username
    password = var.db_password
    host     = var.db_url
    port     = tostring(var.db_port)
    dbname   = var.db_name
  })
}
