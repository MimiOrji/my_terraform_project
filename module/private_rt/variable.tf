variable "vpc_id" {}
variable "nat_id" {}
variable "private_subnet_id" {}
variable "private_rt_cidr" {
  type = string
}
variable "private_rt_name" {
  type = string
}
