resource "aws_nat_gateway" "nat" {
  allocation_id = var.eip_id_nat
  subnet_id     = var.public_subnet_id

  tags = {
    Name = var.nat_name
  }
}