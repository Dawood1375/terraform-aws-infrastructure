output "vpc_id" {
  description = "ID of the development VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block of the development VPC"
  value       = module.vpc.vpc_cidr
}

output "default_security_group_id" {
  description = "Default security group ID"
  value       = module.vpc.default_security_group_id
}

output "public_subnet_id" {
  description = "ID of the development public subnet"
  value       = module.subnets.public_subnet_id
}

output "private_subnet_id" {
  description = "ID of the development private subnet"
  value       = module.subnets.private_subnet_id
}

output "web_security_group_id" {
  description = "ID of the development web security group"
  value       = module.security_groups.web_security_group_id
}

output "ec2_instance_id" {
  description = "ID of the development EC2 instance"
  value       = module.ec2.instance_id
}

output "ec2_public_ip" {
  description = "Public IP of the development EC2 instance"
  value       = module.ec2.public_ip
}

output "ec2_public_dns" {
  description = "Public DNS of the development EC2 instance"
  value       = module.ec2.public_dns
}

output "private_subnet_2_id" {
  description = "ID of the second private subnet"
  value       = module.subnets.private_subnet_2_id
}

output "private_security_group_id" {
  description = "Private EC2 security group ID"
  value       = module.security_groups.private_security_group_id
}

output "private_ec2_instance_id" {
  description = "Private EC2 instance ID"
  value       = module.private_ec2.instance_id
}

output "private_ec2_private_ip" {
  description = "Private EC2 private IP address"
  value       = module.private_ec2.private_ip
}

output "rds_security_group_id" {
  description = "RDS security group ID"
  value       = module.security_groups.rds_security_group_id
}

output "rds_endpoint" {
  description = "PostgreSQL RDS endpoint"
  value       = module.rds.db_endpoint
}

output "rds_address" {
  description = "PostgreSQL RDS hostname"
  value       = module.rds.db_address
}

output "rds_port" {
  description = "PostgreSQL port"
  value       = module.rds.db_port
}
