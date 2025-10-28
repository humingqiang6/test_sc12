# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # This example uses AWS provider, but could be adapted for other cloud providers
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS provider
provider "aws" {
  region = var.aws_region
}

# Define variables
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

# Virtual Machine resource (AWS EC2 Instance)
resource "aws_instance" "vm" {
  ami           = "ami-0c02fb55956c7d316" # Amazon Linux 2 AMI
  instance_type = var.instance_type

  tags = {
    Name = "terraform-vm"
  }

  # Optional: Add key pair for SSH access
  # key_name = "your-key-pair"

  # Optional: Add security group
  # vpc_security_group_ids = [aws_security_group.vm_sg.id]
}

# Optional: Security group for the VM
resource "aws_security_group" "vm_sg" {
  name_prefix = "terraform-vm-"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}