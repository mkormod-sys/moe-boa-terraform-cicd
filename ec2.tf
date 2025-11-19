resource "aws_instance" "example" {
  ami           = var.moe-os-image
  instance_type = var.machine-size
  key_name = var.private_key_name
  count = var.novm

#  adding security group to ec2 vm
  vpc_security_group_ids = [aws_security_group.moe_sec-group.id]
  tags = {
    Name = "${var.vm_name}-${count.index}"

  }
}