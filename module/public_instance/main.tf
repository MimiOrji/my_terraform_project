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

resource "aws_instance" "public_instance" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type_public
  availability_zone = var.availability_zone
  key_name = var.key_name
  associate_public_ip_address = "true"
  subnet_id = var.public_subnet_id
  vpc_security_group_ids = [ var.public_sg_id ]
  user_data = var.user_data_public

  tags = {
    Name = var.instance_type_public_name
  }
}