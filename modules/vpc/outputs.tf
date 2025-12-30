# VPC module outputs

output "onprem_vpc_id" {
	value = aws_vpc.onprem.id
}

output "cloud_vpc_id" {
	value = aws_vpc.cloud.id
}

output "onprem_cidr" {
  value = var.onprem_cidr
}
