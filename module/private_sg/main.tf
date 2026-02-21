resource "aws_security_group" "private_sg" {
  description = "Allow TLS inbound traffic"
  vpc_id      = var.vpc_id

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    security_groups = [ var.public_sg_id ]
  }

  tags = {
    Name = var.private_sg_name
  }
}