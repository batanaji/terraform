# Main Application VPC

resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-main-vpc"
  }
}

# Second VPC for Transit Gateway Connectivity
# Created only when enable_second_vpc = true

resource "aws_vpc" "second" {
  count = var.enable_second_vpc ? 1 : 0

  cidr_block = var.second_vpc_cidr

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-second-vpc"
  }
}
