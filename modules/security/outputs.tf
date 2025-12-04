output "nginx_security_group_id" {
  description = "ID do Security Group Nginx"
  value       = aws_security_group.nginx.id
}

output "private_security_group_id" {
  description = "ID do Security Group Privado"
  value       = aws_security_group.private.id
}
