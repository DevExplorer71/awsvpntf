# Output for cloud security group
output "cloud_sg_id" {
	value = aws_security_group.cloud_sg.id
}
# Key module outputs


output "onprem_igw_id" {
	value = aws_internet_gateway.onprem_igw.id
}

output "cloud_igw_id" {
	value = aws_internet_gateway.cloud_igw.id
}

output "onprem_sg_id" {
	value = aws_security_group.onprem_sg.id
}


