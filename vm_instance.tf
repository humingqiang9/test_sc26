# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # This example uses the null provider for demonstration
    # In practice, you would use a cloud provider like aws, azure, gcp, etc.
  }
}

# Example virtual machine resource (using null_resource as a placeholder)
# In a real scenario, this would be something like aws_instance, azurerm_virtual_machine, etc.
resource "null_resource" "vm_example" {
  # This is a placeholder - in real usage, you would have actual VM configuration
  triggers = {
    name = "vm-instance"
  }
  
  # Provisioners would go here to configure the VM
}

# If using AWS, the resource would look more like this:
/*
resource "aws_instance" "web" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  
  tags = {
    Name = "WebServerInstance"
  }
}
*/

# If using Azure, the resource would look more like this:
/*
resource "azurerm_virtual_machine" "main" {
  name                  = "my-vm"
  location              = "West Europe"
  resource_group_name   = "my-resource-group"
  network_interface_ids = ["${azurerm_network_interface.main.id}"]
  vm_size               = "Standard_F2"

  storage_os_disk {
    name          = "myOsDisk"
    caching       = "ReadWrite"
    create_option = "FromImage"
  }

  os_profile {
    computer_name  = "hostname"
    admin_username = "testadmin"
    admin_password = "Password1234!"
  }

  os_profile_linux_config {
    disable_password_authentication = false
  }

  storage_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "16.04-LTS"
    version   = "latest"
  }
}
*/