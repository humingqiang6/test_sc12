# Define an output to display the public IP
output "public_ip" {
  description = "Public IP address"
  value       = var.public_ip # This assumes you have a variable defined for the public IP
  sensitive   = false
}

# Define a local value to generate a random filename
locals {
  random_filename = "public_ip_${random_string.filename.result}.txt"
}

# Create a random string for the filename
resource "random_string" "filename" {
  length  = 8
  special = false
  upper   = false
}

# Use a local provisioner to save the IP to a file with the random name
resource "null_resource" "save_ip" {
  triggers = {
    public_ip = var.public_ip
    filename  = local.random_filename
  }

  provisioner "local-exec" {
    command = <<EOT
      echo "${var.public_ip}" > "${local.random_filename}"
      echo "Public IP saved to file: ${local.random_filename}"
    EOT
  }
}

# Define the variable for the public IP
variable "public_ip" {
  description = "The public IP address to save"
  type        = string
}