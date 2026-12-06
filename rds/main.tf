resource "aws_db_subnet_group" "subnet_group" {
  name        = var.db_subnet_group_name
  description = var.db_subnet_group_description
  subnet_ids  = var.subnet_ids
}

resource "aws_db_instance" "db_instance" {
  identifier                 = var.db_instance_identifier
  allocated_storage          = var.allocated_storage
  engine                     = var.engine
  engine_version             = var.engine_version
  instance_class             = var.instance_class
  name                       = var.name
  username                   = var.username
  password                   = var.password
  parameter_group_name       = var.parameter_group_name
  option_group_name          = var.option_group_name
  db_subnet_group_name       = aws_db_subnet_group.subnet_group.name
  vpc_security_group_ids     = var.vpc_security_group_ids
  multi_az                   = var.multi_az
  publicly_accessible        = var.publicly_accessible
  storage_type               = var.storage_type
  backup_retention_period    = var.backup_retention_period
  backup_window              = var.backup_window
  maintenance_window         = var.maintenance_window
  auto_minor_version_upgrade = var.auto_minor_version_upgrade
  deletion_protection        = var.deletion_protection
}