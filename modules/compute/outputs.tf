output "nginx_instance_id" {
  description = "ID da instância Nginx"
  value       = aws_instance.nginx.id
}

output "nginx_public_ip" {
  description = "IP público da instância Nginx"
  value       = aws_instance.nginx.public_ip
}

output "nginx_private_ip" {
  description = "IP privado da instância Nginx"
  value       = aws_instance.nginx.private_ip
}

output "backend_instance_id" {
  description = "ID da instância Backend"
  value       = aws_instance.backend.id
}

output "backend_private_ip" {
  description = "IP privado da instância Backend"
  value       = aws_instance.backend.private_ip
}

output "frontend_1_instance_id" {
  description = "ID da instância Frontend 1"
  value       = aws_instance.frontend_1.id
}

output "frontend_1_private_ip" {
  description = "IP privado da instância Frontend 1"
  value       = aws_instance.frontend_1.private_ip
}

output "frontend_2_instance_id" {
  description = "ID da instância Frontend 2"
  value       = aws_instance.frontend_2.id
}

output "frontend_2_private_ip" {
  description = "IP privado da instância Frontend 2"
  value       = aws_instance.frontend_2.private_ip
}
