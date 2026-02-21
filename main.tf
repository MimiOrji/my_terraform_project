locals {
  env = terraform.workspace
}

module "vpc" {
  source = "./module/vpc"
  vpc_cidr = var.vpc_cidr[local.env]
  vpc_name = var.vpc_name[local.env]
}
module "public_subnet" {
  source = "./module/public_subnet"
  vpc_id = module.vpc.vpc_id
  public_subnet_cidr = var.public_subnet_cidr[local.env]
  availability_zone = var.availability_zone
  public_subnet_name = var.public_subnet_name[local.env]
}
module "public_sg" {
  source = "./module/public_sg"
  vpc_id = module.vpc.vpc_id
  public_sg_name = var.public_sg_name[local.env]
}
module "igw" {
  source = "./module/igw"
  vpc_id = module.vpc.vpc_id
  igw_name = var.igw_name[local.env]
}
module "public_rt" {
  source = "./module/public_rt"
  vpc_id = module.vpc.vpc_id
  igw_id = module.igw.igw_id
  public_subnet_id = module.public_subnet.public_subnet_id
  public_rt_cidr = var.public_rt_cidr[local.env]
  public_rt_name = var.public_rt_name[local.env]
}
module "public_instance" {
  source = "./module/public_instance"
  public_subnet_id = module.public_subnet.public_subnet_id
  public_sg_id = module.public_sg.public_sg_id
  availability_zone = var.availability_zone
  key_name = var.key_name
  user_data_public = var.user_data_public
  instance_type_public = var.instance_type_public[local.env]
  instance_type_public_name = var.instance_type_public_name[local.env]
}
# private networking
module "private_subnet" {
  source = "./module/private_subnet"
  vpc_id = module.vpc.vpc_id
  private_subnet_cidr = var.private_subnet_cidr[local.env]
  availability_zone = var.availability_zone
  private_subnet_name = var.private_subnet_name[local.env]
}
module "private_sg" {
  source = "./module/private_sg"
  vpc_id = module.vpc.vpc_id
  public_sg_id = module.public_sg.public_sg_id
  private_sg_name = var.private_sg_name[local.env]
}
module "eip_nat" {
  source = "./module/eip_nat"
  eip_name_nat = var.eip_name_nat[local.env]
}
module "nat" {
  source = "./module/nat"
  eip_id_nat = module.eip_nat.eip_id_nat
  public_subnet_id = module.public_subnet.public_subnet_id
  nat_name = var.nat_name[local.env]
}
module "private_rt" {
  source = "./module/private_rt"
  vpc_id = module.vpc.vpc_id
  nat_id = module.nat.nat_id
  private_subnet_id = module.private_subnet.private_subnet_id
  private_rt_cidr = var.private_rt_cidr[local.env]
  private_rt_name = var.private_rt_name[local.env]
}
module "private_instance" {
  source = "./module/private_instance"
  private_subnet_id = module.private_subnet.private_subnet_id
  private_sg_id = module.private_sg.private_sg_id
  key_name = var.key_name
  availability_zone = var.availability_zone
  user_data_private = var.user_data_private
  instance_type_private = var.instance_type_private[local.env]
  instance_type_private_name = var.instance_type_private_name[local.env]
}
