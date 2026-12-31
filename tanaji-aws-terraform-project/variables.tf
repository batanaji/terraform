# General Configuration

variable "aws_region" {
  description = "AWS Region for deployment"
  type        = string
  default     = "eu-north-1"
}

variable "project_name" {
  description = "Name of the Terraform project"
  type        = string
  default     = "tanaji-aws-terraform-lab"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}

# EC2 Configuration

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

# Main VPC Configuration

variable "vpc_cidr" {
  description = "CIDR block for the main VPC"
  type        = string
  default     = "10.10.0.0/16"
}

variable "public_subnet_1_cidr" {
  description = "First public subnet CIDR"
  type        = string
  default     = "10.10.1.0/24"
}

variable "public_subnet_2_cidr" {
  description = "Second public subnet CIDR"
  type        = string
  default     = "10.10.2.0/24"
}

variable "private_subnet_1_cidr" {
  description = "First private subnet CIDR"
  type        = string
  default     = "10.10.11.0/24"
}

variable "private_subnet_2_cidr" {
  description = "Second private subnet CIDR"
  type        = string
  default     = "10.10.12.0/24"
}

# Optional Networking Features

variable "enable_nat_gateway" {
  description = "Enable NAT Gateway for private subnet internet access"
  type        = bool
  default     = false
}

variable "enable_transit_gateway" {
  description = "Enable Transit Gateway connectivity"
  type        = bool
  default     = false
}

variable "enable_second_vpc" {
  description = "Create a second VPC for Transit Gateway testing"
  type        = bool
  default     = false
}

# Second VPC Configuration

variable "second_vpc_cidr" {
  description = "CIDR block for the second VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "second_vpc_private_subnet_cidr" {
  description = "Private subnet CIDR in the second VPC"
  type        = string
  default     = "10.20.1.0/24"
}

# Security Configuration

variable "enable_ssh" {
  description = "Enable SSH access to EC2"
  type        = bool
  default     = false
}

variable "ssh_allowed_cidr" {
  description = "Allowed IPv4 CIDR for SSH access"
  type        = string
  default     = "127.0.0.1/32"
}

# Application Configuration

variable "application_port" {
  description = "Public HTTP port for the application"
  type        = number
  default     = 80
}
