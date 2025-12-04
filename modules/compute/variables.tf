variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "public_subnet_id" {
  type = string
}

variable "private_subnet_id" {
  type = string
}

variable "nginx_security_group_id" {
  type = string
}

variable "private_security_group_id" {
  type = string
}

variable "instance_type_nginx" {
  type = string
}

variable "instance_type_backend" {
  type = string
}

variable "instance_type_frontend" {
  type = string
}

variable "ami_id" {
  type = string
}

variable "key_name" {
  type = string
}

variable "backend_user_data" {
  type = string
}

variable "frontend_user_data" {
  type = string
}

variable "nginx_user_data" {
  type = string
}