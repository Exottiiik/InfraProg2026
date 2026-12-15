locals {
  name_prefix = "${var.project}-${var.env}"
}

resource "aws_vpc" "main" {
  #checkov:skip=CKV2_AWS_11:La journalisation des flux reseau est reportee pour ce TP. Le diagnostic reseau ne disposera pas de ces journaux dans staging.
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${local.name_prefix}-vpc"
  }
}

resource "aws_default_security_group" "main" {
  vpc_id = aws_vpc.main.id

  ingress = []
  egress  = []
}

resource "aws_subnet" "public" {
  for_each = var.subnets_by_az

  vpc_id                  = aws_vpc.main.id
  availability_zone       = each.key
  cidr_block              = each.value.public_cidr
  map_public_ip_on_launch = false

  tags = {
    Name = "${local.name_prefix}-public-${each.key}"
  }
}

resource "aws_subnet" "private" {
  for_each = var.subnets_by_az

  vpc_id                  = aws_vpc.main.id
  availability_zone       = each.key
  cidr_block              = each.value.private_cidr
  map_public_ip_on_launch = false

  tags = {
    Name = "${local.name_prefix}-private-${each.key}"
  }
}
