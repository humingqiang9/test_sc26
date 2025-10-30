resource "server_instance" "example" {
  name              = "example-server"
  instance_type     = "t2.micro"
  availability_zone = "us-west-2a"
  
  network_interface {
    subnet_id = "subnet-12345"
    security_groups = [
      "sg-12345"
    ]
  }
  
  tags = {
    Name = "example-server"
    Environment = "development"
  }
}