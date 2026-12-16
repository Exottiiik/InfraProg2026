terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      Environment = "Staging"
      Service     = "web"
    }
  }
}

data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "heh-tfstate-staging-ag"
    key    = "staging/network/terraform.tfstate"
    region = "us-east-1"
  }

  defaults = {
    vpc_id = "vpc-00000000"
    public_subnet_ids = {
      "us-east-1a" = "subnet-00000000"
      "us-east-1b" = "subnet-00000000"
    }
  }
}

data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

module "application" {
  source = "../../../modules/application"

  project          = var.project
  environment      = var.environment
  vpc_id           = try(data.terraform_remote_state.network.outputs.vpc_id, "vpc-00000000")
  public_subnet_id = try(data.terraform_remote_state.network.outputs.public_subnet_ids[var.availability_zone], "subnet-00000000")
  ami_id           = nonsensitive(data.aws_ssm_parameter.al2023.value)
  instance_type    = var.instance_type
}