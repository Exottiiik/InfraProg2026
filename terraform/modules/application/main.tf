terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

locals {
  name_prefix = "${var.project}-${var.environment}"
}

resource "aws_security_group" "web" {
  #checkov:skip=CKV_AWS_260:La demo HTTP du TP est accessible sans liste d'IP autorisees. Exception temporaire, a retirer si l'acces peut etre limite aux testeurs.
  #checkov:skip=CKV_AWS_382:La sortie non restreinte est conservee temporairement pendant le TP. Restreindre les ports apres verification des besoins du script d'installation.
  name_prefix = "${local.name_prefix}-web-"
  description = "Allow public HTTP traffic"
  vpc_id      = var.vpc_id

  ingress {
    description = "Public HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Outbound traffic for package installation"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.name_prefix}-web-sg"
  }
}

resource "aws_instance" "web" {
  #checkov:skip=CKV_AWS_88:L'IP publique permet de tester directement la page Nginx via le DNS public pendant le TP. L'instance sera detruite apres verification.
  #checkov:skip=CKV2_AWS_41:L'instance sert une page Nginx et n'a pas de besoin identifie d'appeler les API AWS. Aucun profil IAM n'est ajoute pour ce TP.
  #checkov:skip=CKV_AWS_126:Le monitoring detaille est reporte. La validation du TP porte sur l'acces HTTP, pas sur des metriques a la minute.
  #checkov:skip=CKV_AWS_135:L'optimisation EBS n'est pas configuree explicitement pour ce TP. Reevaluer selon le type d'instance retenu et les besoins en I/O.
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.web.id]

  root_block_device {
    encrypted = true
  }

  metadata_options {
    http_tokens = "required"
  }

  user_data = templatefile("${path.module}/templates/user_data.sh.tpl", {
    page_text = "${var.project} - ${var.environment}"
  })

  user_data_replace_on_change = true

  tags = {
    Name = "${local.name_prefix}-web"
  }
}
