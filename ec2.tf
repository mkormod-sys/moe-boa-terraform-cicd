resource "aws_instance" "example" {
  ami           = var.moe-os-image
  instance_type = var.machine-size
  key_name = var.private_key_name
  tags = {
    Name = var.vm_name

  }
}