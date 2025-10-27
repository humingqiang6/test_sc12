# Terraform configuration for a virtual machine

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define variables
variable "instance_type" {
  description = "The type of instance to start"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "The AMI to use for the instance"
  type        = string
  default     = "ami-0c02fb55956c7d316"  # Amazon Linux 2 AMI
}

# Virtual Machine Resource
resource "aws_instance" "example_vm" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "example-vm"
  }
}

# Output the instance ID
output "instance_id" {
  description = "ID of the created instance"
  value       = aws_instance.example_vm.id
}