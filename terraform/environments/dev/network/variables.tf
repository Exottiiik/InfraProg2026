variable "project" {
  description = "Project name used in resource names and tags."
  type        = string
}

variable "env" {
  description = "Deployment environment."
  type        = string
}

variable "region" {
  description = "AWS region where the network is deployed."
  type        = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC."
  type        = string
}

variable "subnets_by_az" {
  description = "Public and private subnet CIDR blocks per availability zone."
  type = map(object({
    public_cidr  = string
    private_cidr = string
  }))
}

variable "single_nat_gateway" {
  description = "Use one shared NAT gateway instead of one per availability zone."
  type        = bool
}
