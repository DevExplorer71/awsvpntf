variable "cloud_vpc_id" {
	type = string
}
variable "cloud_vgw_asn" {
	type = number
}
variable "onprem_cgw_asn" {
	type = number
}
variable "onprem_vpn_public_ip" {
	type = string
}
variable "onprem_vpn_depends_on" {
	type = any
}
variable "onprem_cidr" {
	type = string
	default = "192.168.1.0/24"
}
