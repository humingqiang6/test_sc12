# Terraform configuration for a virtual machine
terraform {
  required_providers {
    # Example using a common provider like AWS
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
  default     = "us-west-2"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the instance"
  type        = string
  default     = "ami-0c02fb55956c7d316" # Amazon Linux 2 AMI
}

# Virtual Machine Resource (AWS EC2 Instance)
resource "aws_instance" "vm" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "terraform-vm"
  }

  # Optional: Add key pair for SSH access
  # key_name = "your-key-pair-name"

  # Optional: Add security group
  # vpc_security_group_ids = [aws_security_group.vm_sg.id]

  # Optional: Add user data for initialization
  # user_data = <<-EOF
  #             #!/bin/bash
  #             echo "Hello, World" > index.html
  #             nohup python3 -m http.server 80 &
  #             EOF
}

# Optional: Security Group for the VM
resource "aws_security_group" "vm_sg" {
  name        = "terraform-vm-sg"
  description = "Security group for Terraform VM"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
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

# Output the instance ID and public IP
output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.vm.id
}

output "public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.vm.public_ip
}