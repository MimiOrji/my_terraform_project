vpc_cidr = {
  prod = "10.0.0.0/16"
  dev = "10.1.0.0/16"
  staging = "10.2.0.0/16"
}
public_subnet_cidr = {
  prod = "10.0.1.0/24"
  dev = "10.1.1.0/24"
  staging = "10.2.1.0/24"
}
private_subnet_cidr = {
  prod = "10.0.2.0/24"
  dev = "10.1.2.0/24"
  staging = "10.2.2.0/24"
}
private_rt_cidr = {
  prod = "0.0.0.0/0"
  dev = "0.0.0.0/0"
  staging = "0.0.0.0/0"
}
public_rt_cidr = {
  prod = "0.0.0.0/0"
  dev = "0.0.0.0/0"
  staging = "0.0.0.0/0"
}
instance_type_public = {
  prod = "t3.micro"
  dev = "t3.small"
  staging = "c7i-flex.large"
}
instance_type_private = {
  prod = "t3.small"
  dev = "t3.micro"
  staging = "c7i-flex.large"
}
availability_zone = "us-east-1a"

# user_data public
user_data_public = <<-EOF
#!/bin/bash
apt update -y
apt install nginx -y
systemctl start nginx
systemctl enable nginx
EOF

# user_data private
user_data_private = <<-EOF
#!/bin/bash
apt update -y
apt install apache -y
systemctl start apache
systemctl enable apache
EOF


# tag_names
vpc_name = {
  prod = "vpc_prod"
  dev = "vpc_dev"
  staging = "vpc_staging"
}
public_subnet_name = {
  prod = "prod_public_subnet"
  dev = "dev_public_subnet"
  staging = "staging_public_subnet"
}
private_subnet_name = {
  prod = "prod_private_subnet"
  dev = "dev_private_subnet"
  staging = "staging_private_subnet"
}
public_sg_name = {
  prod = "prod_public_sg"
  dev = "dev_public_sg"
  staging = "staging_public_sg"
}
private_sg_name = {
  prod = "prod_private_sg"
  dev = "dev_private_sg"
  staging = "staging_private_sg"
}
igw_name = {
  prod = "prod_igw"
  dev = "dev_igw"
  staging = "staging_igw"
}
eip_name_nat = {
  prod = "prod_eip"
  dev = "dev_eip"
  staging = "staging_eip"
}
nat_name = {
  prod = "prod_nat"
  dev = "dev_nat"
  staging = "staging_nat"
}
private_rt_name = {
  prod = "prod_private_rt"
  dev = "dev_private_rt"
  staging = "staging_private_rt"
}
public_rt_name = {
  prod = "prod_public_rt"
  dev = "dev_public_rt"
  staging = "staging_public_rt"
}
instance_type_public_name = {
  prod = "prod_public"
  dev = "dev_public"
  staging = "staging_public"
}
instance_type_private_name = {
  prod = "prod_private"
  dev = "dev_private"
  staging = "staging_private"
}
key_name = "workspace"