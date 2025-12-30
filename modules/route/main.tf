# Cloud Route Table

# Cloud Route Table
resource "aws_route_table" "cloud_rt" {
	vpc_id = var.cloud_vpc_id
}

# Ensure IGW route for public internet access
resource "aws_route" "cloud_default" {
	route_table_id         = aws_route_table.cloud_rt.id
	destination_cidr_block = "0.0.0.0/0"
	gateway_id             = var.cloud_igw_id
}

# Route from Cloud to OnPrem via VGW


# Route from Cloud to OnPrem via VGW (if using VGW)
resource "aws_route" "cloud_to_onprem_vpn" {
	count                  = var.cloud_vgw_id != "" ? 1 : 0
	route_table_id         = aws_route_table.cloud_rt.id
	destination_cidr_block = "192.168.0.0/16"
	gateway_id             = var.cloud_vgw_id
}

# Route from Cloud to OnPrem via EC2 ENI (for EC2-based VPN)
resource "aws_route" "cloud_to_onprem_ec2vpn" {
	count                  = var.cloud_vgw_id == "" ? 1 : 0
	route_table_id         = aws_route_table.cloud_rt.id
	destination_cidr_block = "192.168.0.0/16"
	network_interface_id   = var.cloud_vpn_eni_id
	depends_on             = [aws_route_table.cloud_rt]
}

# Associate Cloud Subnet with Cloud Route Table
resource "aws_route_table_association" "cloud_assoc" {
	subnet_id      = var.cloud_subnet_id
	route_table_id = aws_route_table.cloud_rt.id
}

# OnPrem Route Table (for completeness, with default IGW route)
resource "aws_route_table" "onprem_rt" {
	vpc_id = var.onprem_vpc_id
}

# Route from OnPrem to Cloud via VPN EC2 ENI
resource "aws_route" "onprem_to_cloud_vpn" {
	route_table_id         = aws_route_table.onprem_rt.id
	destination_cidr_block = "10.0.0.0/16"
	network_interface_id   = var.onprem_vpn_eni_id
}

resource "aws_route" "onprem_default" {
	route_table_id         = aws_route_table.onprem_rt.id
	destination_cidr_block = "0.0.0.0/0"
	gateway_id             = var.onprem_igw_id
}

# Associate OnPrem Subnet with OnPrem Route Table
resource "aws_route_table_association" "onprem_assoc" {
	subnet_id      = var.onprem_subnet_id
	route_table_id = aws_route_table.onprem_rt.id
}
