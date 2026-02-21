data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"]
}

resource "aws_instance" "private_instance" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type_private
  availability_zone = var.availability_zone
  key_name = var.key_name
  subnet_id = var.private_subnet_id
  vpc_security_group_ids = [ var.private_sg_id ]
  user_data = var.user_data_private

  tags = {
    Name = var.instance_type_private_name
  }
}