# Discover the latest Amazon Linux 2023 x86_64 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-x86_64"]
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

  filter {
    name   = "state"
    values = ["available"]
  }
}

# Security group for web instances
resource "aws_security_group" "web" {
  name        = "${var.name}-web-sg"
  description = "Security group for ShopLite web instances"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.name}-web-sg"
  }
}

# Create one HTTP ingress rule for each CIDR
resource "aws_vpc_security_group_ingress_rule" "http" {
  for_each = toset(var.http_cidrs)

  security_group_id = aws_security_group.web.id
  description       = "Allow HTTP traffic"
  cidr_ipv4         = each.value
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

# Allow outbound IPv4 traffic
resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.web.id
  description       = "Allow all outbound IPv4 traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

# EC2 web instances
resource "aws_instance" "web" {
  count = var.instance_count

  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  subnet_id = element(var.subnet_ids, count.index)

  vpc_security_group_ids = [
    aws_security_group.web.id
  ]

  associate_public_ip_address = true

  # Require IMDSv2
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
  }

  # Encrypted root EBS volume
  root_block_device {
    volume_type           = "gp3"
    volume_size           = 8
    encrypted             = true
    delete_on_termination = true
  }

  # Avoid surplus CPU credit charges
  credit_specification {
    cpu_credits = "standard"
  }

  # Install and configure Nginx
  user_data = <<-USERDATA
    #!/bin/bash
    set -euxo pipefail

    dnf install -y nginx

    cat > /usr/share/nginx/html/index.html <<'HTML'
    <!DOCTYPE html>
    <html lang="en">
    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>ShopLite Infrastructure</title>
      <style>
        body {
          font-family: Arial, sans-serif;
          background: #f1f5f9;
          color: #1e293b;
          text-align: center;
          padding: 60px 20px;
        }
        .container {
          background: white;
          max-width: 700px;
          margin: auto;
          padding: 35px;
          border-radius: 12px;
        }
        h1 { color: #2563eb; }
        .success { color: #15803d; }
      </style>
    </head>
    <body>
      <div class="container">
        <h1>ShopLite Infrastructure</h1>
        <h2>IaC Lab 5 - Reusable Terraform Modules</h2>
        <p class="success">Nginx deployment successful</p>
        <p>Environment: ${var.name}</p>
        <p>Instance index: ${count.index}</p>
        <p>Student: Syed Anshal Ali Shah</p>
        <p>Instructor: Haroon Khan</p>
        <p>PSEB DevOps Bootcamp</p>
        <p>Provisioned using Terraform on AWS</p>
      </div>
    </body>
    </html>
    HTML

    systemctl enable --now nginx
  USERDATA

  tags = {
    Name = "${var.name}-web-${count.index}"
    Role = "web"
  }

  depends_on = [
    aws_vpc_security_group_ingress_rule.http,
    aws_vpc_security_group_egress_rule.all
  ]
}
