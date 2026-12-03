# Test config version: 4

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "wiz_test_allow_all" {
  name        = "wiz-test-allow-all"
  description = "Test security group allowing inbound access from any IP address"
  vpc_id      = "vpc-0123456789abcdef0" # Replace with a real VPC ID if you plan to apply it

  ingress {
    description      = "Allow SSH from anywhere"
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name    = "wiz-test-allow-all"
    Version = "1.0.0" # Bump this value to commit a quick change
  }
}

resource "aws_security_group" "wiz_test_rdp_open" {
  name        = "wiz-test-rdp-open"
  description = "Test security group allowing RDP from anywhere"
  vpc_id      = "vpc-0123456789abcdef0"

  ingress {
    description = "Allow RDP from anywhere"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
