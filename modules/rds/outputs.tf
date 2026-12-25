output "db_endpoint" {
  description = "PostgreSQL database endpoint"
  value       = aws_db_instance.postgres.endpoint
}

output "db_address" {
  description = "PostgreSQL database hostname"
  value       = aws_db_instance.postgres.address
}

output "db_port" {
  description = "PostgreSQL database port"
  value       = aws_db_instance.postgres.port
}

output "db_name" {
  description = "PostgreSQL database name"
  value       = aws_db_instance.postgres.db_name
}
