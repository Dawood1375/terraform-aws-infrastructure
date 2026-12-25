output "instance_id" {
  description = "Private EC2 instance ID"
  value       = aws_instance.private.id
}

output "private_ip" {
  description = "Private EC2 private IP address"
  value       = aws_instance.private.private_ip
}
