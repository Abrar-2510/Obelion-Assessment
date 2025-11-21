output "frontend_ip" {
  description = "Frontend public IP"
  value       = aws_instance.frontend.public_ip
}

output "backend_ip" {
  description = "Backend public IP"
  value       = aws_instance.backend.public_ip
}

output "mysql_endpoint" {
  description = "RDS MySQL endpoint"
  value       = aws_db_instance.mysql.endpoint
}
