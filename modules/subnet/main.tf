resource "aws_subnet" "onprem_subnet" {
	vpc_id            = var.onprem_vpc_id
	cidr_block        = var.onprem_subnet_cidr
	availability_zone = var.onprem_az
	tags = { Name = "OnPrem-Subnet" }
}

resource "aws_subnet" "cloud_subnet" {
	vpc_id            = var.cloud_vpc_id
	cidr_block        = var.cloud_subnet_cidr
	availability_zone = var.cloud_az
	tags = { Name = "Cloud-Subnet" }
}
