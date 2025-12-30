provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source     = "./modules/vpc"
  onprem_cidr = "192.168.0.0/16"
  cloud_cidr  = "10.0.0.0/16"
}

module "subnet" {
  source             = "./modules/subnet"
  onprem_vpc_id      = module.vpc.onprem_vpc_id
  onprem_subnet_cidr = "192.168.1.0/24"
  onprem_az          = "us-east-1a"
  cloud_vpc_id       = module.vpc.cloud_vpc_id
  cloud_subnet_cidr  = "10.0.1.0/24"
  cloud_az           = "us-east-1a"
}

module "vpn" {
  source                = "./modules/vpn"
  cloud_vpc_id          = module.vpc.cloud_vpc_id
  cloud_vgw_asn         = 64512
  onprem_cgw_asn        = 65000
  onprem_vpn_public_ip  = module.ec2.onprem_vpn_public_ip
  onprem_vpn_depends_on = [module.ec2]
  onprem_cidr           = "192.168.0.0/16"
}

module "route" {
  source           = "./modules/route"
  onprem_vpc_id    = module.vpc.onprem_vpc_id
  onprem_igw_id    = module.key.onprem_igw_id # Placeholder, update as needed
  onprem_subnet_id = module.subnet.onprem_subnet_id
  onprem_vpn_eni_id = module.ec2.onprem_vpn_eni_id
  cloud_vpc_id     = module.vpc.cloud_vpc_id
  cloud_igw_id     = module.key.cloud_igw_id # Placeholder, update as needed
  cloud_vgw_id     = module.vpn.cloud_vgw_id
  cloud_subnet_id  = module.subnet.cloud_subnet_id
  cloud_vpn_eni_id = module.ec2.cloud_vpn_eni_id
}


module "ec2" {
  source               = "./modules/ec2"
  onprem_ami           = "ami-053b0d53c279acc90" # Ubuntu 22.04 LTS (us-east-1)
  onprem_instance_type = "t2.micro"
  onprem_subnet_id     = module.subnet.onprem_subnet_id
  onprem_sg_id         = module.key.onprem_sg_id
  onprem_user_data     = <<-EOF
#!/bin/bash
set -e
apt-get update
apt-get install -y libreswan
systemctl enable ipsec
# Best practice: fetch or generate /etc/ipsec.conf and /etc/ipsec.secrets after deployment
# using the VPN tunnel details from AWS (see README for manual or script instructions).
EOF
  cloud_ami            = "ami-053b0d53c279acc90" # Ubuntu 22.04 LTS (us-east-1)
  cloud_instance_type  = "t2.micro"
  cloud_subnet_id      = module.subnet.cloud_subnet_id
  cloud_sg_id          = module.key.cloud_sg_id
  key_name             = "betakey"
}

module "key" {
  source        = "./modules/key"
  onprem_vpc_id = module.vpc.onprem_vpc_id
  cloud_vpc_id  = module.vpc.cloud_vpc_id
  cloud_cidr    = var.cloud_cidr
  onprem_cidr   = module.vpc.onprem_cidr
}

module "nacl" {
  source            = "./modules/nacl"
  cloud_vpc_id      = module.vpc.cloud_vpc_id
  cloud_subnet_id   = module.subnet.cloud_subnet_id
  onprem_vpc_id     = module.vpc.onprem_vpc_id
  onprem_subnet_id  = module.subnet.onprem_subnet_id
}

