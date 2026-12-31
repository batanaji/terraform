# -----------------------------------------
# Main VPC - Public Route Table
# -----------------------------------------

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-public-rt"
  }
}

# Public internet route

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id
}

# Public subnet associations

resource "aws_route_table_association" "public_1" {
  subnet_id      = aws_subnet.public_1.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_2" {
  subnet_id      = aws_subnet.public_2.id
  route_table_id = aws_route_table.public.id
}

# -----------------------------------------
# Main VPC - Private Route Table
# -----------------------------------------

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-private-rt"
  }
}

# Private subnet associations

resource "aws_route_table_association" "private_1" {
  subnet_id      = aws_subnet.private_1.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_2" {
  subnet_id      = aws_subnet.private_2.id
  route_table_id = aws_route_table.private.id
}

# NAT Gateway route
# Created only when NAT Gateway is enabled

resource "aws_route" "private_nat" {
  count = var.enable_nat_gateway ? 1 : 0

  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main[0].id
}

# -----------------------------------------
# Transit Gateway Route - Main VPC
# -----------------------------------------

resource "aws_route" "main_to_second_vpc" {
  count = var.enable_transit_gateway ? 1 : 0

  route_table_id         = aws_route_table.private.id
  destination_cidr_block = var.second_vpc_cidr
  transit_gateway_id     = aws_ec2_transit_gateway.main[0].id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.main
  ]
}

# -----------------------------------------
# Second VPC - Private Route Table
# -----------------------------------------

resource "aws_route_table" "second_private" {
  count = var.enable_second_vpc ? 1 : 0

  vpc_id = aws_vpc.second[0].id

  tags = {
    Name = "${var.project_name}-second-private-rt"
  }
}

# Second VPC subnet association

resource "aws_route_table_association" "second_private" {
  count = var.enable_second_vpc ? 1 : 0

  subnet_id      = aws_subnet.second_private[0].id
  route_table_id = aws_route_table.second_private[0].id
}

# -----------------------------------------
# Transit Gateway Route - Second VPC
# -----------------------------------------

resource "aws_route" "second_to_main_vpc" {
  count = var.enable_transit_gateway ? 1 : 0

  route_table_id         = aws_route_table.second_private[0].id
  destination_cidr_block = var.vpc_cidr
  transit_gateway_id     = aws_ec2_transit_gateway.main[0].id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.second
  ]
}
