# Latest Amazon Linux 2023 x86_64 AMI
data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# Application Load Balancer
resource "aws_lb" "main" {
  name               = "${var.name}-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [aws_security_group.alb.id]
  subnets         = var.public_subnet_ids

  enable_deletion_protection = false
  drop_invalid_header_fields = true

  tags = {
    Name = "${var.name}-alb"
  }
}

# Application target group
resource "aws_lb_target_group" "app" {
  name        = "${var.name}-tg"
  port        = 80
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = var.vpc_id

  deregistration_delay = 30

  health_check {
    enabled             = true
    path                = "/"
    protocol            = "HTTP"
    port                = "traffic-port"
    matcher             = "200"
    interval            = 15
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 3
  }


  tags = {
    Name = "${var.name}-tg"
  }
}

# HTTP listener
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}

# EC2 launch template
resource "aws_launch_template" "app" {
  name_prefix = "${var.name}-app-"

  image_id      = data.aws_ssm_parameter.al2023.value
  instance_type = var.instance_type

  update_default_version = true

  iam_instance_profile {
    name = aws_iam_instance_profile.app.name
  }

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = [aws_security_group.app.id]
    delete_on_termination       = true
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
  }

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = 10
      volume_type           = "gp3"
      encrypted             = true
      delete_on_termination = true
    }
  }

  user_data = base64encode(templatefile(
    "${path.module}/app.sh.tftpl",
    {
      aws_region     = var.aws_region
      repository_url = var.frontend_repository_url
      registry       = split("/", var.frontend_repository_url)[0]
      frontend_tag   = var.frontend_tag
    }
  ))

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name        = "${var.name}-app"
      Project     = "ShopLite"
      Environment = "dev"
      Owner       = "Anshal"
      ManagedBy   = "Terraform"
      Lab         = "IaC-Lab-6"
    }
  }

  tag_specifications {
    resource_type = "volume"

    tags = {
      Name    = "${var.name}-app-volume"
      Project = "ShopLite"
      Lab     = "IaC-Lab-6"
    }
  }

  tags = {
    Name = "${var.name}-app-template"
  }
}

# Auto Scaling Group
resource "aws_autoscaling_group" "app" {
  name = "${var.name}-asg"

  min_size         = var.desired_capacity
  desired_capacity = var.desired_capacity
  max_size         = var.desired_capacity + 1

  vpc_zone_identifier = var.private_subnet_ids
  target_group_arns   = [aws_lb_target_group.app.arn]

  health_check_type         = "ELB"
  health_check_grace_period = 300

  wait_for_capacity_timeout = "15m"

  launch_template {
    id      = aws_launch_template.app.id
    version = aws_launch_template.app.latest_version
  }

  instance_refresh {
    strategy = "Rolling"

    preferences {
      min_healthy_percentage = 100
      max_healthy_percentage = 150
      instance_warmup        = 120
      skip_matching          = true
      auto_rollback          = true
    }
  }

  tag {
    key                 = "Name"
    value               = "${var.name}-app"
    propagate_at_launch = true
  }

  tag {
    key                 = "Lab"
    value               = "IaC-Lab-6"
    propagate_at_launch = true
  }

  depends_on = [
    aws_lb_listener.http,
    aws_iam_role_policy_attachment.ssm,
    aws_iam_role_policy.ecr_pull
  ]
}
