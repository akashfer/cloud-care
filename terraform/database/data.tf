# terraform/database/data.tf

data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = "cloudcare-tfstate-298434186936"
    key    = "network/terraform.tfstate"
    region = "ap-south-1"
  }
}