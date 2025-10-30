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

# Define a virtual machine resource (example using AWS EC2 instance)
resource "aws_instance" "example_vm" {
  ami           = "ami-0c02fb55956c7d316" # Amazon Linux 2 AMI (us-west-2 region)
  instance_type = "t2.micro"              # Free tier eligible instance type

  tags = {
    Name = "example-vm"
  }

  # Optional: Add key pair for SSH access
  # key_name = "your-key-pair-name"

  # Optional: Configure security group
  # vpc_security_group_ids = [aws_security_group.vm_sg.id]
}

# Optional: Security group for the VM
/*
resource "aws_security_group" "vm_sg" {
  name_prefix = "vm-sg-"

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
*/