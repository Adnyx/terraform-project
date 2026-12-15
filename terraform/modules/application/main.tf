locals {
  naming_prefix = "${var.project}-${var.env}"
}

# Dernière AMI Amazon Linux 2023, lue dans le SSM Parameter Store public d'AWS
data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# Security group : HTTP entrant depuis partout, pas de SSH, tout le sortant
resource "aws_security_group" "web" {
  name        = "${local.naming_prefix}-web-sg"
  description = "HTTP only for the Nginx web server"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.naming_prefix}-web-sg"
  }
}

# Serveur web Nginx dans le sous-réseau public, avec une IP publique
resource "aws_instance" "web" {
  ami                         = data.aws_ssm_parameter.al2023.value
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true

  # Le script est généré à partir du template, avec le projet et l'environnement
  user_data = templatefile("${path.module}/templates/user_data.sh.tpl", {
    project = var.project
    env     = var.env
  })
  user_data_replace_on_change = true

  # Bonne pratique : IMDSv2 obligatoire
  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name = "${local.naming_prefix}-web"
  }
}
