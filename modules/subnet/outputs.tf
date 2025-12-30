# Subnet module outputs

output "onprem_subnet_id" {
	value = aws_subnet.onprem_subnet.id
}

output "cloud_subnet_id" {
	value = aws_subnet.cloud_subnet.id
}
 
# Additional outputs for debugging
