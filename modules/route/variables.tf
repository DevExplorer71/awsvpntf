variable "cloud_vpn_eni_id" {
	description = "ENI ID of the Cloud VPN EC2 instance"
	type        = string
}
variable "onprem_vpc_id" {
	type = string
}
variable "onprem_igw_id" {
	type = string
}
variable "onprem_subnet_id" {
	type = string
}
variable "cloud_vpc_id" {
	type = string
}
variable "cloud_igw_id" {
	type = string
}
variable "cloud_vgw_id" {

	type = string
}
variable "cloud_subnet_id" {
	type = string
}

variable "onprem_vpn_eni_id" {
	description = "ENI ID of the OnPrem VPN EC2 instance"
	type        = string
}
