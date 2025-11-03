/*
* Terraform configuration for a virtual machine
*/

resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}

# Optional: Additional configuration for the VM
resource "aws_key_pair" "auth" {
  key_name   = "temp-key"
  public_key = file(var.public_key_path)  # Need to define this variable or replace with actual key
}

# Security group for the VM
resource "aws_security_group" "instance" {
  name_prefix = "instance-"

  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    cidr_blocks     = ["0.0.0.0/0"]
  }

  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks     = ["0.0.0.0/0"]
  }
}