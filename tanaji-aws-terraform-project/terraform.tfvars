# General Configuration

aws_region   = "eu-north-1"
project_name = "tanaji-aws-terraform-lab"
environment  = "development"

# EC2 Configuration

instance_type = "t3.micro"

# Main VPC

vpc_cidr = "10.10.0.0/16"

# Public Subnets

public_subnet_1_cidr = "10.10.1.0/24"
public_subnet_2_cidr = "10.10.2.0/24"

# Private Subnets

private_subnet_1_cidr = "10.10.11.0/24"
private_subnet_2_cidr = "10.10.12.0/24"

# Optional Networking
# Keep disabled for the low-cost lab.

enable_nat_gateway     = false
enable_transit_gateway = false
enable_second_vpc      = false

# Second VPC Configuration

second_vpc_cidr                = "10.20.0.0/16"
second_vpc_private_subnet_cidr = "10.20.1.0/24"

# Security Configuration
# SSH disabled. We will use AWS Systems Manager.

enable_ssh       = false
ssh_allowed_cidr = "127.0.0.1/32"

# Application Configuration

application_port = 80
