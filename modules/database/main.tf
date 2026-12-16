resource "aws_db_subnet_group" "main" {
  name        = "${var.name}-db-subnets"
  description = "Isolated ShopLite database subnets"

  subnet_ids = var.database_subnet_ids

  tags = {
    Name = "${var.name}-db-subnets"
  }
}

resource "aws_db_instance" "main" {
  identifier = "${var.name}-db"

  engine         = "postgres"
  engine_version = var.engine_version
  instance_class = var.instance_class

  allocated_storage = var.allocated_storage
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = var.database_name
  username = var.master_username
  port     = 5432

  manage_master_user_password = true

  db_subnet_group_name = aws_db_subnet_group.main.name

  vpc_security_group_ids = [
    aws_security_group.database.id
  ]

  publicly_accessible = false
  multi_az            = false

  backup_retention_period    = 1
  auto_minor_version_upgrade = true

  deletion_protection      = false
  skip_final_snapshot      = true
  delete_automated_backups = true

  apply_immediately = true

  copy_tags_to_snapshot = true

  tags = {
    Name = "${var.name}-db"
    Tier = "database"
  }
}
