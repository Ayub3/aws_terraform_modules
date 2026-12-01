variable "db_name" {
    description = "The name of the database to create when the DB instance is created. If omitted, no database is created in the DB instance."
    type        = string
    default     = null
}

variable "db_instance_identifier" {
    description = "The name of the database instance. This parameter is stored as a lowercase string."
    type        = string
}

variable "allocated_storage" {
    description = "The allocated storage in gigabytes. For MariaDB, MySQL, Oracle, and PostgreSQL, the allocated storage must be at least 20 GB."
    type        = number
}

variable "engine" {
    description = "The database engine to use. Valid values are: 'mysql', 'postgres', 'oracle-se2', 'oracle-se1', 'oracle-ee', 'sqlserver-ee', 'sqlserver-se', 'sqlserver-ex', 'sqlserver-web', 'aurora', 'aurora-mysql', 'aurora-postgresql'."
    type        = string
}

variable "engine_version" {
    description = "The version number of the database engine to use."
    type        = string
}

variable "instance_class" {
    description = "The instance type of the RDS instance."
    type        = string
}

variable "username" {
    description = "The username for the database."
    type        = string
}

variable "password" {
    description = "The password for the database."
    type        = string
    sensitive   = true
}

variable "parameter_group_name" {
    description = "The name of the DB parameter group to associate with this instance."
    type        = string
    default     = null
}

variable "option_group_name" {
    description = "The name of the DB option group to associate with this instance."
    type        = string
    default     = null
}

variable "db_subnet_group_name" {
    description = "The name of the DB subnet group to use for the RDS instance."
    type        = string
}

variable "db_subnet_group_description" {
    description = "The description of the DB subnet group."
    type        = string
    default     = null
}

variable "subnet_ids" {
    description = "A list of VPC subnet IDs for the DB subnet group."
    type        = list(string)
}

variable "vpc_security_group_ids" {
    description = "A list of VPC security groups to associate with the RDS instance."
    type        = list(string)
}

variable "multi_az" {
    description = "Specifies if the RDS instance is multi-AZ."
    type        = bool
    default     = false
}

variable "publicly_accessible" {
    description = "Specifies if the RDS instance is publicly accessible."
    type        = bool
    default     = false
}

variable "storage_type" {
    description = "The storage type to be associated with the RDS instance. Valid values are 'standard', 'gp2', and 'io1'."
    type        = string
    default     = "gp2"
}

variable "backup_retention_period" {
    description = "The number of days to retain backups for the RDS instance."
    type        = number
    default     = 7
}

variable "backup_window" {
    description = "The daily time range during which automated backups are created if automated backups are enabled."
    type        = string
    default     = null
}

variable "maintenance_window" {
    description = "The weekly time range during which system maintenance can occur."
    type        = string
    default     = null
}

variable "auto_minor_version_upgrade" {
    description = "Indicates that minor engine upgrades will be applied automatically to the RDS instance during the maintenance window."
    type        = bool
    default     = true
}

variable "deletion_protection" {
    description = "Indicates if the RDS instance should have deletion protection enabled."
    type        = bool
    default     = true
}