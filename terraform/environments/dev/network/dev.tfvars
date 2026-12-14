project            = "heh"
env                = "dev"
region             = "us-east-1"
vpc_cidr           = "10.10.0.0/16"
single_nat_gateway = true

subnets_by_az = {
  "us-east-1a" = {
    public_cidr  = "10.10.101.0/24"
    private_cidr = "10.10.1.0/24"
  }
  "us-east-1b" = {
    public_cidr  = "10.10.102.0/24"
    private_cidr = "10.10.2.0/24"
  }
}
