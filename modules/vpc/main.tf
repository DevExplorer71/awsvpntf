resource "aws_vpc" "onprem" {
	cidr_block = var.onprem_cidr
	tags = { Name = "OnPrem-VPC" }
}

resource "aws_vpc" "cloud" {
	cidr_block = var.cloud_cidr
	tags = { Name = "Cloud-VPC" }
}
