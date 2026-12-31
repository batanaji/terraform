# -----------------------------------------
# General Outputs
# -----------------------------------------

output "aws_region" {
  description = "AWS Region used for deployment"
  value       = var.aws_region
}

output "project_name" {
  description = "Terraform project name"
  value       = var.project_name
}

# -----------------------------------------
# VPC Outputs
# -----------------------------------------

output "main_vpc_id" {
  description = "Main VPC ID"
  value       = aws_vpc.main.id
}

output "second_vpc_id" {
  description = "Second VPC ID when enabled"
  value       = try(aws_vpc.second[0].id, null)
}

# -----------------------------------------
# Subnet Outputs
# -----------------------------------------

output "public_subnet_ids" {
  description = "Public subnet IDs"

  value = [
    aws_subnet.public_1.id,
    aws_subnet.public_2.id
  ]
}

output "private_subnet_ids" {
  description = "Private subnet IDs"

  value = [
    aws_subnet.private_1.id,
    aws_subnet.private_2.id
  ]
}

output "second_vpc_private_subnet_id" {
  description = "Second VPC private subnet ID"
  value       = try(aws_subnet.second_private[0].id, null)
}

# -----------------------------------------
# Internet Gateway
# -----------------------------------------

output "internet_gateway_id" {
  description = "Main VPC Internet Gateway ID"
  value       = aws_internet_gateway.main.id
}

# -----------------------------------------
# Route Tables
# -----------------------------------------

output "public_route_table_id" {
  description = "Public route table ID"
  value       = aws_route_table.public.id
}

output "private_route_table_id" {
  description = "Private route table ID"
  value       = aws_route_table.private.id
}

# -----------------------------------------
# EC2 Outputs
# -----------------------------------------

output "ec2_instance_id" {
  description = "Web application EC2 instance ID"
  value       = aws_instance.web.id
}

output "ec2_public_ip" {
  description = "Web application public IP"
  value       = aws_instance.web.public_ip
}

output "ec2_private_ip" {
  description = "Web application private IP"
  value       = aws_instance.web.private_ip
}

# -----------------------------------------
# Application Outputs
# -----------------------------------------

output "application_url" {
  description = "URL of the Flask application"
  value       = "http://${aws_instance.web.public_ip}"
}

output "application_health_url" {
  description = "Application health check URL"
  value       = "http://${aws_instance.web.public_ip}/health"
}

# -----------------------------------------
# Security Outputs
# -----------------------------------------

output "web_security_group_id" {
  description = "Web application security group ID"
  value       = aws_security_group.web.id
}

output "ec2_iam_role_name" {
  description = "EC2 IAM role name"
  value       = aws_iam_role.ec2_ssm_role.name
}

# -----------------------------------------
# NAT Gateway Outputs
# -----------------------------------------

output "nat_gateway_id" {
  description = "NAT Gateway ID when enabled"
  value       = try(aws_nat_gateway.main[0].id, null)
}

output "nat_elastic_ip" {
  description = "NAT Gateway Elastic IP when enabled"
  value       = try(aws_eip.nat[0].public_ip, null)
}

# -----------------------------------------
# Transit Gateway Outputs
# -----------------------------------------

output "transit_gateway_id" {
  description = "Transit Gateway ID when enabled"
  value       = try(aws_ec2_transit_gateway.main[0].id, null)
}

output "transit_gateway_route_table_id" {
  description = "Transit Gateway route table ID"
  value       = try(aws_ec2_transit_gateway_route_table.main[0].id, null)
}

output "main_vpc_tgw_attachment_id" {
  description = "Main VPC Transit Gateway attachment"
  value       = try(aws_ec2_transit_gateway_vpc_attachment.main[0].id, null)
}

output "second_vpc_tgw_attachment_id" {
  description = "Second VPC Transit Gateway attachment"
  value       = try(aws_ec2_transit_gateway_vpc_attachment.second[0].id, null)
}
