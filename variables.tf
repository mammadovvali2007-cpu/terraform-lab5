# Fayl 2 - Dəyişənlərin idarə olunması

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-north-1"
}

variable "project_name" {
  description = "Resursların adı üçün prefiks"
  type        = string
  default     = "ali-lab5"
}

variable "vpc_cidr" {
  description = "VPC üçün IP diapazonu"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "Subnet üçün IP diapazonu"
  type        = string
  default     = "10.0.1.0/24"
}
