# Public Subnet 1

resource "aws_subnet" "public_1" {
  vpc_id = aws_vpc.main.id

  cidr_block        = var.public_subnet_1_cidr
  availability_zone = "${var.aws_region}a"

  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet-1"
    Tier = "Public"
  }
}

# Public Subnet 2

resource "aws_subnet" "public_2" {
  vpc_id = aws_vpc.main.id

  cidr_block        = var.public_subnet_2_cidr
  availability_zone = "${var.aws_region}b"

  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet-2"
    Tier = "Public"
  }
}

# Private Subnet 1

resource "aws_subnet" "private_1" {
  vpc_id = aws_vpc.main.id

  cidr_block        = var.private_subnet_1_cidr
  availability_zone = "${var.aws_region}a"

  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-private-subnet-1"
    Tier = "Private"
  }
}

# Private Subnet 2

resource "aws_subnet" "private_2" {
  vpc_id = aws_vpc.main.id

  cidr_block        = var.private_subnet_2_cidr
  availability_zone = "${var.aws_region}b"

  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-private-subnet-2"
    Tier = "Private"
  }
}

# Second VPC Private Subnet
# Created only when the second VPC is enabled

resource "aws_subnet" "second_private" {
  count = var.enable_second_vpc ? 1 : 0

  vpc_id = aws_vpc.second[0].id

  cidr_block        = var.second_vpc_private_subnet_cidr
  availability_zone = "${var.aws_region}a"

  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-second-vpc-private-subnet"
    Tier = "Private"
  }
}

