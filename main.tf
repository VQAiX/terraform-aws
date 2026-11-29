
provider "aws" {
  region = var.aws_region
}

data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "lab_vpc" {
  cidr_block = var.vpc_cidr

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.project_name}-vpc"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_subnet" "lab_subnet" {
  vpc_id = aws_vpc.lab_vpc.id

  cidr_block = var.subnet_cidr

  availability_zone = data.aws_availability_zones.available.names[0]

  map_public_ip_on_launch = false

  tags = {
    Name        = "${var.project_name}-subnet"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_security_group" "lab_sg" {
  name        = "${var.project_name}-sg"
  description = "Security Group for Lab 5"
  vpc_id      = aws_vpc.lab_vpc.id

  ingress = []
  egress  = []

  tags = {
    Name        = "${var.project_name}-sg"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
