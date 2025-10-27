# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - this would depend on your cloud provider
    # For AWS, Azure, GCP, etc.
  }
}

# Example VM resource (using AWS as an example)
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0" # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
  
  # Optional: Add key pair for SSH access
  # key_name = "my-key-pair"
  
  # Optional: Configure VPC and security groups
  # vpc_security_group_ids = [aws_security_group.vm_sg.id]
  # subnet_id = aws_subnet.public.id
}

# Example of additional resources that might be needed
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

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "us-west-2a"
}
*/