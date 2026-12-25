variable "db_password" {
  description = "Master password for PostgreSQL RDS"
  type        = string
  sensitive   = true
}
