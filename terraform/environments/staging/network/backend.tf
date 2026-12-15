terraform {
  backend "s3" {
    bucket  = "heh-tfstate-dev-ag"
    key     = "staging/network/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
