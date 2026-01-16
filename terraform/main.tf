terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.30"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}

#################### EC2 ######################

resource "aws_instance" "app_server" {
  ami           = "ami-830c94e3"   # keep your AMI
  instance_type = "t2.micro"

  tags = {
    Name = "Terraform_Demo"
  }
}

################### S3 bucket #####################

resource "aws_s3_bucket" "demo_bucket" {
  bucket = "terraform-dishachauhan-bucket-123456"  # MUST be globally unique

  tags = {
    Name = "Terraform_Demo_Bucket"
  }
}

