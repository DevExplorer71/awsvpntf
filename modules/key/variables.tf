# Key module variables

variable "onprem_vpc_id" {
	description = "ID of the on-prem VPC"
	type        = string
}

variable "cloud_vpc_id" {
	description = "ID of the cloud VPC"
	type        = string
}

# Cloud VPC CIDR block for security group rules

variable "cloud_cidr" {
	description = "CIDR block for the cloud VPC. Used for security group rules."
	type        = string
}

# On-prem CIDR block for security group rules
variable "onprem_cidr" {
	description = "CIDR block for the on-prem VPC. Used for security group rules."
	type        = string
}

