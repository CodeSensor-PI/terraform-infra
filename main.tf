terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Módulo de Rede
module "network" {
  source = "./modules/network"

  project_name      = var.project_name
  environment       = var.environment
  vpc_cidr          = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone = var.availability_zone
  aws_region        = var.aws_region
}

# Módulo de Segurança
module "security" {
  source = "./modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.network.vpc_id
  vpc_cidr     = var.vpc_cidr
}

# Módulo de Compute
module "compute" {
  source = "./modules/compute"

  project_name             = var.project_name
  environment              = var.environment
  public_subnet_id         = module.network.public_subnet_id
  private_subnet_id        = module.network.private_subnet_id
  nginx_security_group_id  = module.security.nginx_security_group_id
  private_security_group_id = module.security.private_security_group_id
  
  instance_type_nginx     = var.instance_type_nginx
  instance_type_backend   = var.instance_type_backend
  instance_type_frontend  = var.instance_type_frontend
  ami_id                  = var.ami_id
  key_name                = var.key_name
  
  backend_user_data   = file("${path.module}/modules/compute/user_data_backend.sh")
  frontend_user_data  = file("${path.module}/modules/compute/user_data_frontend.sh")
  nginx_user_data     = file("${path.module}/modules/compute/user_data_nginx.sh")
}
