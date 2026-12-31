# -----------------------------------------
# Web Application Security Group
# -----------------------------------------

resource "aws_security_group" "web" {
  name_prefix = "${var.project_name}-web-"
  description = "Security group for Tanaji Flask application"

  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-web-sg"
  }
}

# Allow HTTP access from the internet

resource "aws_vpc_security_group_ingress_rule" "web_http" {
  security_group_id = aws_security_group.web.id

  description = "Allow HTTP access"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = var.application_port
  to_port     = var.application_port
  ip_protocol = "tcp"

  tags = {
    Name = "${var.project_name}-http-ingress"
  }
}

# Optional SSH access

resource "aws_vpc_security_group_ingress_rule" "web_ssh" {
  count = var.enable_ssh ? 1 : 0

  security_group_id = aws_security_group.web.id

  description = "Restricted SSH access"

  cidr_ipv4   = var.ssh_allowed_cidr
  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"

  tags = {
    Name = "${var.project_name}-ssh-ingress"
  }
}

# Allow outbound HTTP

resource "aws_vpc_security_group_egress_rule" "web_http_out" {
  security_group_id = aws_security_group.web.id

  description = "Allow outbound HTTP"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  tags = {
    Name = "${var.project_name}-http-egress"
  }
}

# Allow outbound HTTPS

resource "aws_vpc_security_group_egress_rule" "web_https_out" {
  security_group_id = aws_security_group.web.id

  description = "Allow outbound HTTPS"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"

  tags = {
    Name = "${var.project_name}-https-egress"
  }
}

# -----------------------------------------
# Private Network Test Security Group
# -----------------------------------------

resource "aws_security_group" "private_test" {
  count = var.enable_second_vpc ? 1 : 0

  name_prefix = "${var.project_name}-private-test-"
  description = "Security group for private connectivity testing"

  vpc_id = aws_vpc.second[0].id

  tags = {
    Name = "${var.project_name}-private-test-sg"
  }
}

# Allow ICMP from Main VPC for ping testing

resource "aws_vpc_security_group_ingress_rule" "private_icmp" {
  count = var.enable_second_vpc ? 1 : 0

  security_group_id = aws_security_group.private_test[0].id

  description = "Allow ICMP from main VPC"

  cidr_ipv4   = var.vpc_cidr
  ip_protocol = "icmp"
  from_port   = -1
  to_port     = -1

  tags = {
    Name = "${var.project_name}-icmp-ingress"
  }
}

# Allow outbound traffic to Main VPC

resource "aws_vpc_security_group_egress_rule" "private_to_main" {
  count = var.enable_second_vpc ? 1 : 0

  security_group_id = aws_security_group.private_test[0].id

  description = "Allow outbound traffic to main VPC"

  cidr_ipv4   = var.vpc_cidr
  ip_protocol = "-1"

  tags = {
    Name = "${var.project_name}-private-egress"
  }
}
