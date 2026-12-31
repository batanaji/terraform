# -----------------------------------------
# Transit Gateway
# -----------------------------------------

resource "aws_ec2_transit_gateway" "main" {
  count = var.enable_transit_gateway ? 1 : 0

  description = "Transit Gateway for Tanaji AWS Terraform Lab"

  amazon_side_asn = 64512

  auto_accept_shared_attachments = "enable"

  default_route_table_association = "disable"
  default_route_table_propagation = "disable"

  dns_support = "enable"

  tags = {
    Name = "${var.project_name}-tgw"
  }
}

# -----------------------------------------
# Main VPC Attachment
# -----------------------------------------

resource "aws_ec2_transit_gateway_vpc_attachment" "main" {
  count = var.enable_transit_gateway ? 1 : 0

  subnet_ids = [
    aws_subnet.private_1.id
  ]

  transit_gateway_id = aws_ec2_transit_gateway.main[0].id

  vpc_id = aws_vpc.main.id

  dns_support = "enable"

  tags = {
    Name = "${var.project_name}-main-vpc-tgw-attachment"
  }
}

# -----------------------------------------
# Second VPC Attachment
# -----------------------------------------

resource "aws_ec2_transit_gateway_vpc_attachment" "second" {
  count = var.enable_transit_gateway ? 1 : 0

  subnet_ids = [
    aws_subnet.second_private[0].id
  ]

  transit_gateway_id = aws_ec2_transit_gateway.main[0].id

  vpc_id = aws_vpc.second[0].id

  dns_support = "enable"

  tags = {
    Name = "${var.project_name}-second-vpc-tgw-attachment"
  }
}

# -----------------------------------------
# Transit Gateway Route Table
# -----------------------------------------

resource "aws_ec2_transit_gateway_route_table" "main" {
  count = var.enable_transit_gateway ? 1 : 0

  transit_gateway_id = aws_ec2_transit_gateway.main[0].id

  tags = {
    Name = "${var.project_name}-tgw-route-table"
  }
}

# -----------------------------------------
# Route Table Associations
# -----------------------------------------

resource "aws_ec2_transit_gateway_route_table_association" "main" {
  count = var.enable_transit_gateway ? 1 : 0

  transit_gateway_attachment_id = aws_ec2_transit_gateway_vpc_attachment.main[0].id

  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main[0].id
}

resource "aws_ec2_transit_gateway_route_table_association" "second" {
  count = var.enable_transit_gateway ? 1 : 0

  transit_gateway_attachment_id = aws_ec2_transit_gateway_vpc_attachment.second[0].id

  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main[0].id
}

# -----------------------------------------
# Route to Main VPC
# -----------------------------------------

resource "aws_ec2_transit_gateway_route" "to_main" {
  count = var.enable_transit_gateway ? 1 : 0

  destination_cidr_block = var.vpc_cidr

  transit_gateway_attachment_id = aws_ec2_transit_gateway_vpc_attachment.main[0].id

  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main[0].id
}

# -----------------------------------------
# Route to Second VPC
# -----------------------------------------

resource "aws_ec2_transit_gateway_route" "to_second" {
  count = var.enable_transit_gateway ? 1 : 0

  destination_cidr_block = var.second_vpc_cidr

  transit_gateway_attachment_id = aws_ec2_transit_gateway_vpc_attachment.second[0].id

  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main[0].id
}
