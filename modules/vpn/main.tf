resource "aws_vpn_gateway" "cloud_vgw" {
	vpc_id         = var.cloud_vpc_id
	amazon_side_asn = var.cloud_vgw_asn
	tags = { Name = "Cloud-VGW" }
}

resource "aws_customer_gateway" "onprem_cgw" {
	bgp_asn    = var.onprem_cgw_asn
	ip_address = var.onprem_vpn_public_ip
	type       = "ipsec.1"
	tags       = { Name = "OnPrem-CGW" }
	depends_on = [var.onprem_vpn_depends_on]
}

resource "aws_vpn_connection" "cloud_to_onprem" {
	customer_gateway_id = aws_customer_gateway.onprem_cgw.id
	vpn_gateway_id      = aws_vpn_gateway.cloud_vgw.id
	type                = "ipsec.1"
	static_routes_only  = true
	tags = { Name = "Cloud-OnPrem-VPN" }
}

resource "aws_vpn_connection_route" "cloud_to_onprem_route" {
	vpn_connection_id     = aws_vpn_connection.cloud_to_onprem.id
	destination_cidr_block = var.onprem_cidr
}
