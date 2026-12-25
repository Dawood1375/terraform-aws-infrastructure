output "web_security_group_id" {
  description = "ID of the web security group"
  value       = aws_security_group.web.id
}


output "private_security_group_id" {
  description = "Security group ID for private EC2"
  value       = aws_security_group.private.id
}

output "rds_security_group_id" {
  description = "Security group ID for PostgreSQL RDS"
  value       = aws_security_group.rds.id
}
