# Fayl 4 - Terraform State üçün S3 bucket konfiqurasiyası
# "bucket" sahəsinə 1-ci addımda yaratdığınız bucket-in adını yazın.

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "ali-mammadov-lab5-tfstate"
    key    = "lab5/terraform.tfstate"
    region = "eu-north-1"
  }
}
