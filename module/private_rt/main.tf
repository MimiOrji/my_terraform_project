resource "aws_route_table" "private_rt" {
  vpc_id = var.vpc_id

  route {
    cidr_block = var.private_rt_cidr
    nat_gateway_id = var.nat_id
  }

  tags = {
    Name = var.private_rt_name
  }
}
resource "aws_route_table_association" "private_assoc" {
  subnet_id      = var.private_subnet_id
  route_table_id = aws_route_table.private_rt.id
}