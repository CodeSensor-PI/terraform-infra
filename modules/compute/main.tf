data "aws_ssm_parameter" "ubuntu_2404" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

# EC2 Nginx (Pública)
resource "aws_instance" "nginx" {
  ami                    = data.aws_ssm_parameter.ubuntu_2404.value
  instance_type          = var.instance_type_nginx
  subnet_id              = var.public_subnet_id
  vpc_security_group_ids = [var.nginx_security_group_id]
  key_name               = var.key_name != "" ? var.key_name : null

  user_data = var.nginx_user_data != "" ? var.nginx_user_data : null

  associate_public_ip_address = true

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 20
    delete_on_termination = true
  }

  tags = {
    Name        = "${var.project_name}-nginx"
    Project     = var.project_name
    Environment = var.environment
    Role        = "nginx"
  }
}

# EC2 Backend (Privada)
resource "aws_instance" "backend" {
  ami                    = data.aws_ssm_parameter.ubuntu_2404.value
  instance_type          = var.instance_type_backend
  subnet_id              = var.private_subnet_id
  vpc_security_group_ids = [var.private_security_group_id]
  key_name               = var.key_name != "" ? var.key_name : null

  user_data = var.backend_user_data != "" ? var.backend_user_data : null

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 30
    delete_on_termination = true
  }

  tags = {
    Name        = "${var.project_name}-backend"
    Project     = var.project_name
    Environment = var.environment
    Role        = "backend"
  }
}

# EC2 Frontend 1 (Privada)
resource "aws_instance" "frontend_1" {
  ami                    = data.aws_ssm_parameter.ubuntu_2404.value
  instance_type          = var.instance_type_frontend
  subnet_id              = var.private_subnet_id
  vpc_security_group_ids = [var.private_security_group_id]
  key_name               = var.key_name != "" ? var.key_name : null

  user_data = var.frontend_user_data != "" ? var.frontend_user_data : null

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 20
    delete_on_termination = true
  }

  tags = {
    Name        = "${var.project_name}-frontend-1"
    Project     = var.project_name
    Environment = var.environment
    Role        = "frontend"
  }
}

# EC2 Frontend 2 (Privada)
resource "aws_instance" "frontend_2" {
  ami                    = data.aws_ssm_parameter.ubuntu_2404.value
  instance_type          = var.instance_type_frontend
  subnet_id              = var.private_subnet_id
  vpc_security_group_ids = [var.private_security_group_id]
  key_name               = var.key_name != "" ? var.key_name : null

  user_data = var.frontend_user_data != "" ? var.frontend_user_data : null

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 20
    delete_on_termination = true
  }

  tags = {
    Name        = "${var.project_name}-frontend-2"
    Project     = var.project_name
    Environment = var.environment
    Role        = "frontend"
  }
}
