# terraform/learn-terraform/main.tf
# Zero-cost sandbox: only reads (data sources), creates nothing billable.

terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

# DATA SOURCES — read-only lookups. These create nothing and cost nothing.
data "aws_caller_identity" "current" {}     # who am I?
data "aws_region" "current" {}              # which region?
data "aws_availability_zones" "available" { # which AZs are usable here?
  state = "available"
}

# OUTPUTS — print useful info after apply.
output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "current_region" {
  value = data.aws_region.current.name
}

output "availability_zones" {
  value = data.aws_availability_zones.available.names
}
