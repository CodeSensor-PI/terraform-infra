# VPC Outputs
output "vpc_id" {
  description = "ID da VPC"
  value       = module.network.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block da VPC"
  value       = module.network.vpc_cidr
}

# Subnets Outputs
output "public_subnet_id" {
  description = "ID da subnet pública"
  value       = module.network.public_subnet_id
}

output "private_subnet_id" {
  description = "ID da subnet privada"
  value       = module.network.private_subnet_id
}

# Gateways Outputs
output "internet_gateway_id" {
  description = "ID do Internet Gateway"
  value       = module.network.internet_gateway_id
}

output "nat_gateway_id" {
  description = "ID do NAT Gateway"
  value       = module.network.nat_gateway_id
}

# Route Tables Outputs
output "public_route_table_id" {
  description = "ID da Route Table pública"
  value       = module.network.public_route_table_id
}

output "private_route_table_id" {
  description = "ID da Route Table privada"
  value       = module.network.private_route_table_id
}

# Security Groups Outputs
output "nginx_security_group_id" {
  description = "ID do Security Group Nginx"
  value       = module.security.nginx_security_group_id
}

output "private_security_group_id" {
  description = "ID do Security Group Privado"
  value       = module.security.private_security_group_id
}

# EC2 Nginx Outputs
output "nginx_instance_id" {
  description = "ID da instância Nginx"
  value       = module.compute.nginx_instance_id
}

output "nginx_public_ip" {
  description = "IP público da instância Nginx"
  value       = module.compute.nginx_public_ip
}

output "nginx_private_ip" {
  description = "IP privado da instância Nginx"
  value       = module.compute.nginx_private_ip
}

# EC2 Backend Outputs
output "backend_instance_id" {
  description = "ID da instância Backend"
  value       = module.compute.backend_instance_id
}

output "backend_private_ip" {
  description = "IP privado da instância Backend"
  value       = module.compute.backend_private_ip
}

# EC2 Frontend 1 Outputs
output "frontend_1_instance_id" {
  description = "ID da instância Frontend 1"
  value       = module.compute.frontend_1_instance_id
}

output "frontend_1_private_ip" {
  description = "IP privado da instância Frontend 1"
  value       = module.compute.frontend_1_private_ip
}

# EC2 Frontend 2 Outputs
output "frontend_2_instance_id" {
  description = "ID da instância Frontend 2"
  value       = module.compute.frontend_2_instance_id
}

output "frontend_2_private_ip" {
  description = "IP privado da instância Frontend 2"
  value       = module.compute.frontend_2_private_ip
}

# Summary
output "infrastructure_summary" {
  description = "Resumo da infraestrutura"
  value = {
    region           = var.aws_region
    project          = var.project_name
    environment      = var.environment
    vpc_cidr         = var.vpc_cidr
    nginx_access_url = "http://${module.compute.nginx_public_ip}"
  }
}
