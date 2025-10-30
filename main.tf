terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# Define a random string for the output filename
resource "random_string" "filename" {
  length  = 16
  special = false
  upper   = false
}

# Define output for public IP (example using a data source or resource that would have a public IP)
output "public_ip" {
  value = var.public_ip_address != "" ? var.public_ip_address : "127.0.0.1"
  description = "Public IP address"
}

output "output_filename" {
  value = "${random_string.filename.result}.txt"
  description = "Random filename for saving the public IP"
}

# Define variable for public IP (for demonstration purposes)
variable "public_ip_address" {
  description = "Public IP address to output"
  type        = string
  default     = ""
}