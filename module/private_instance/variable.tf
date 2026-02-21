variable "private_sg_id" {}
variable "private_subnet_id" {}
variable "availability_zone" {}
variable "user_data_private" {}
variable "instance_type_private" {
  type = string
}
variable "instance_type_private_name" {
  type = string
}
variable "key_name" {}