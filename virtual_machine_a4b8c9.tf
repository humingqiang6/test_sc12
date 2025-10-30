# Terraform configuration for a virtual machine

terraform {
  required_version = ">= 1.0"
  required_providers {
    # Using the null provider for this example as no specific cloud provider is mentioned
    # In real usage, you would specify aws, azurerm, google, etc.
  }
}

# Virtual Machine resource
# Using null_resource as a generic example - in practice, this would be specific to your cloud provider
resource "null_resource" "vm_instance" {
  # This resource represents a virtual machine
  # In a real scenario, you would use provider-specific resources like:
  # - aws_instance for AWS
  # - azurerm_virtual_machine for Azure
  # - google_compute_instance for GCP
  
  # Example of how a real VM resource might look (commented out):
  # resource "aws_instance" "web_server" {
  #   ami           = "ami-0c55b159cbfafe1d0"
  #   instance_type = "t3.micro"
  #   
  #   tags = {
  #     Name = "WebServer"
  #     Environment = "Dev"
  #   }
  # }
  
  # For this example, we'll just track a simple attribute
  triggers = {
    creation_time = "${timestamp()}"
  }
}

# Data source example (optional)
data "null_data_source" "vm_config" {
  inputs = {
    name        = "my-vm-instance"
    environment = "development"
    os_type     = "linux"
  }
}

# Output values
output "vm_name" {
  value       = data.null_data_source.vm_config.outputs.name
  description = "Name of the virtual machine"
}

output "vm_environment" {
  value       = data.null_data_source.vm_config.outputs.environment
  description = "Environment where the VM is deployed"
}