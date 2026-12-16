resource "aws_security_group" "database" {
  name        = "${var.name}-db-sg"
  description = "PostgreSQL access from application instances only"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.name}-db-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "postgres" {
  security_group_id            = aws_security_group.database.id
  referenced_security_group_id = var.app_security_group_id

  description = "PostgreSQL from application security group"
  ip_protocol = "tcp"
  from_port   = 5432
  to_port     = 5432
}
