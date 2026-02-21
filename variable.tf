variable "vpc_cidr" {
  type = map(string)
}
variable "public_subnet_cidr" {
  type = map(string)
}
variable "private_subnet_cidr" {
  type = map(string)
}
variable "public_rt_cidr" {
  type = map(string)
}
variable "private_rt_cidr" {
  type = map(string)
}
variable "instance_type_public" {
  type = map(string)
}
variable "instance_type_private" {
  type = map(string)
}
variable "user_data_public" {}
variable "user_data_private" {}
variable "availability_zone" {}




# tags_names
variable "vpc_name" {
  type = map(string)
}
variable "public_subnet_name" {
  type = map(string)
}
variable "private_subnet_name" {
  type = map(string)
}
variable "public_sg_name" {
  type = map(string)
}
variable "private_sg_name" {
  type = map(string)
}
variable "igw_name" {
  type = map(string)
}
variable "public_rt_name" {
  type = map(string)
}
variable "eip_name_nat" {
  type = map(string)
}
variable "nat_name" {
    type = map(string)
}
variable "private_rt_name" {
  type = map(string)
}
variable "instance_type_public_name" {
  type = map(string)
}
variable "instance_type_private_name" {
  type = map(string)
}
variable "key_name" {}