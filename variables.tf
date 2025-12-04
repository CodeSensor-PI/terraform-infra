variable "aws_region" {
  description = "Região AWS"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome do projeto"
  type        = string
  default     = "psirizerio"
}

variable "environment" {
  description = "Ambiente (dev, hom, prod)"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block da VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR subnet pública"
  type        = string
  default     = "10.0.0.0/25"
}

variable "private_subnet_cidr" {
  description = "CIDR subnet privada"
  type        = string
  default     = "10.0.0.128/25"
}

variable "availability_zone" {
  description = "AZ"
  type        = string
  default     = "us-east-1a"
}

variable "instance_type_nginx" {
  description = "Tipo da instância Nginx"
  type        = string
  default     = "t3.micro"
}

variable "instance_type_backend" {
  description = "Tipo da instância Backend"
  type        = string
  default     = "t3.medium"
}

variable "instance_type_frontend" {
  description = "Tipo da instância Frontend"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI Ubuntu"
  type        = string
  default     = "ami-0c02fb55956c7d316"
}

variable "key_name" {
  description = "Key Pair"
  type        = string
  default     = ""
}
