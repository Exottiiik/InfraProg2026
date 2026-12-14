terraform {
  backend "s3" {
    bucket  = "heh-tfstate-dev-ag"
    key     = "dev/application/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
