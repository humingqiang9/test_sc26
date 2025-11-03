resource "server_instance" "example" {
  name         = "example-server"
  size         = "medium"
  image        = "ubuntu-20.04"
  region       = "us-east-1"
  
  network_interface {
    subnet_id = "subnet-12345"
    security_groups = ["sg-12345"]
  }
  
  tags = {
    Name        = "example-server"
    Environment = "development"
  }
}