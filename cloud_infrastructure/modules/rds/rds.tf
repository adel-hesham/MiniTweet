resource "aws_security_group" "database_security_group" {
  name        = "minitweet-${var.environment}-db-sg"
  description = "enable postgres access on port 5432"
  vpc_id      = var.vpc_id

  ingress {
    description     = "postgres port"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [var.node_sg]
  }



  tags = {
    Name = "minitweet-${var.environment}-db-sg"
  }
}


# create the subnet group for the rds instance
resource "aws_db_subnet_group" "database_subnet_group" {
  name        = "minitweet-${var.environment}-db-subnets"
  subnet_ids  = var.subnet_ids
  description = "subnets group for database"

  tags = {
    Name = "minitweet-${var.environment}-db-subnets"
  }
}

resource "aws_db_parameter_group" "minitweet_pg" {
  name   = "minitweet-postgres-ssl"
  family = "postgres15" # must match your engine version

  parameter {
    name         = "rds.force_ssl"
    value        = "0"
    apply_method = "immediate" # dynamic parameter
  }
}


# create the rds instance
resource "aws_db_instance" "main_db_instance" {
  engine                 = "postgres"
  engine_version         = 15
  multi_az               = false
  identifier             = "minitweet-${var.environment}-db"
  username               = "${var.db_username}"
  password               = "${var.db_password}" # use a secure password in production
  instance_class         = "db.t3.micro"
  allocated_storage      = 200
  db_subnet_group_name   = aws_db_subnet_group.database_subnet_group.name
  vpc_security_group_ids = [aws_security_group.database_security_group.id]
  availability_zone      = var.availability_zone
  db_name                = "${var.db_name}"
  skip_final_snapshot    = true
  parameter_group_name   = aws_db_parameter_group.minitweet_pg.name
}
