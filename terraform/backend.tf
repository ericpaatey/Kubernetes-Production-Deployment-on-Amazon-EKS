terraform {

  backend "s3" {

    bucket         = "eks-prod-terraform-state"
    key            = "eks/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
  }
}