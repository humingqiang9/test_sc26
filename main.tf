# Define a basic Terraform configuration to output a public IP

variable "public_ip" {
  description = "Public IP address"
  type        = string
  default     = "1.2.3.4"  # Default value for demonstration purposes
}

output "public_ip_address" {
  value       = var.public_ip
  description = "The public IP address"
  sensitive   = false
}