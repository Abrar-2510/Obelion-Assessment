provider "aws" {
  region = "us-east-1" # Change if needed
}

# Security Group for Frontend & Backend
resource "aws_security_group" "app_sg" {
  name        = "app-sg"
  description = "Allow SSH and HTTP"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # SSH access
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # HTTP
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Frontend EC2
resource "aws_instance" "frontend" {
  ami           = "ami-0dba2cb6798deb6d8" # Ubuntu 22.04
  instance_type = "t2.micro"
  key_name      = var.key_name
  security_groups = [aws_security_group.app_sg.name]
  tags = { Name = "frontend-server" }
}

# Backend EC2
resource "aws_instance" "backend" {
  ami           = "ami-0dba2cb6798deb6d8"
  instance_type = "t2.micro"
  key_name      = var.key_name
  security_groups = [aws_security_group.app_sg.name]
  tags = { Name = "backend-server" }
}

# MySQL RDS
resource "aws_db_instance" "mysql" {
  allocated_storage    = 20
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t2.micro"
  name                 = "ecommercedb"
  username             = var.db_user
  password             = var.db_password
  skip_final_snapshot  = true
  publicly_accessible  = false
}

# SNS topic for alerts
resource "aws_sns_topic" "alert" {
  name = "cpu-alert-topic"
}

# CPU Alerts for frontend
resource "aws_cloudwatch_metric_alarm" "frontend_cpu" {
  alarm_name          = "frontend-cpu-alarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 50
  alarm_actions       = [aws_sns_topic.alert.arn]
  dimensions = { InstanceId = aws_instance.frontend.id }
}

# CPU Alerts for backend
resource "aws_cloudwatch_metric_alarm" "backend_cpu" {
  alarm_name          = "backend-cpu-alarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 50
  alarm_actions       = [aws_sns_topic.alert.arn]
  dimensions = { InstanceId = aws_instance.backend.id }
}
