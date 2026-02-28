provider "aws" {
  region = us-east-1
}


terraform {
  backend "s3" {
    bucket = "githubaction-terraform-cicd-pipeline"
    key = "tfstatefile"
    region = "us-east-1"
    encrypt = true
    dynamodb_table = "tfstatelocking"
  }
}


MODULES

module "vpc" {
  source = "./modules/vpc"

}