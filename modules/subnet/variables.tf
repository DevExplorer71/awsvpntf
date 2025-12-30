variable "onprem_vpc_id" {
	description = "On-prem VPC ID"
	type        = string
}
variable "onprem_subnet_cidr" {
	description = "On-prem subnet CIDR"
	type        = string
}
variable "onprem_az" {
	description = "On-prem availability zone"
	type        = string
}
variable "cloud_vpc_id" {
	description = "Cloud VPC ID"
	type        = string
}
variable "cloud_subnet_cidr" {
	description = "Cloud subnet CIDR"
	type        = string
}
variable "cloud_az" {
	description = "Cloud availability zone"
	type        = string
}
