variable "public_subnet_id" {}
variable "public_sg_id" {}
variable "availability_zone" {}
variable "user_data_public" {}
variable "instance_type_public" {
  type = string
}
variable "instance_type_public_name" {
  type = string
}
variable "key_name" {}