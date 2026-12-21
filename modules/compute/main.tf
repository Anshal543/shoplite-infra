# Security group for web instances
resource "aws_security_group" "web" {
  name_prefix = "${var.name}-web-sg-"
  description = "Security group for ShopLite web instances"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.name}-web-sg"
  }

  lifecycle {
    create_before_destroy = true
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

  ami           = var.ami_id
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
  user_data = templatefile("${path.module}/templates/cloud-init.yaml.tftpl", {
    environment    = var.environment
    release        = var.release
    instance_index = count.index
  })

  user_data_replace_on_change = true

  tags = {
    Name = "${var.name}-web-${count.index}"
    Role = "web"
  }

  depends_on = [
    aws_vpc_security_group_ingress_rule.http,
    aws_vpc_security_group_egress_rule.all
  ]

  lifecycle {
    create_before_destroy = true
  }
}
