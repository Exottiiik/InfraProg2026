terraform {
  backend "s3" {
    bucket  = "heh-tfstate-dev-ag"
    key     = "staging/application/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
