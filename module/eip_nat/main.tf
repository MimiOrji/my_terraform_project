resource "aws_eip" "eip_nat" {
  domain = "vpc"

  tags = {
    Name = var.eip_name_nat
  }
}
