# Fayl 1 - AWS Provider və yaradılacaq resurslar

provider "aws" {
  region = var.aws_region
}

# 1) Amazon VPC
resource "aws_vpc" "lab5_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-vpc"
  }
}

# 2) VPC daxilində Subnet
resource "aws_subnet" "lab5_subnet" {
  vpc_id            = aws_vpc.lab5_vpc.id
  cidr_block        = var.subnet_cidr
  availability_zone = "${var.aws_region}a"

  tags = {
    Name = "${var.project_name}-subnet"
  }
}

# 3) VPC-yə bağlı Security Group
resource "aws_security_group" "lab5_sg" {
  name        = "${var.project_name}-sg"
  description = "Lab 5 security group"
  vpc_id      = aws_vpc.lab5_vpc.id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Avtomatik yenilenme testi: yeni port elave edildi
  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-sg"
  }
}
