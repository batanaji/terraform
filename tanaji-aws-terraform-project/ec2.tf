# -----------------------------------------
# Latest Amazon Linux 2023 AMI
# -----------------------------------------

data "aws_ami" "amazon_linux_2023" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

# -----------------------------------------
# Web Application EC2 Instance
# -----------------------------------------

resource "aws_instance" "web" {
  ami           = data.aws_ami.amazon_linux_2023.id
  instance_type = var.instance_type

  subnet_id = aws_subnet.public_1.id

  vpc_security_group_ids = [
    aws_security_group.web.id
  ]

  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  associate_public_ip_address = true

  user_data = templatefile("${path.module}/userdata.sh", {
    project_name = var.project_name
    environment  = var.environment
    aws_region   = var.aws_region

    app_py = base64encode(
      file("${path.module}/application/app.py")
    )

    requirements = base64encode(
      file("${path.module}/application/requirements.txt")
    )

    service_file = base64encode(
      file("${path.module}/application/tanaji-app.service")
    )
  })

  user_data_replace_on_change = true

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true

    tags = {
      Name = "${var.project_name}-root-volume"
    }
  }

  tags = {
    Name = "${var.project_name}-web-server"
    Role = "WebApplication"
  }

  depends_on = [
    aws_route.public_internet,
    aws_route_table_association.public_1,
    aws_iam_role_policy_attachment.ssm_policy
  ]
}
