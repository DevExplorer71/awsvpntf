output "cloud_vpn_eni_id" {
	value = aws_instance.cloud_vm.primary_network_interface_id
}
# EC2 module outputs

output "onprem_public_ip" {
	value = aws_instance.onprem_vpn.public_ip
}

output "onprem_private_ip" {
	value = aws_instance.onprem_vpn.private_ip
}

output "cloud_public_ip" {
	value = aws_instance.cloud_vm.public_ip
}

output "cloud_private_ip" {
	value = aws_instance.cloud_vm.private_ip
}

output "onprem_vpn_public_ip" {
	value = aws_instance.onprem_vpn.public_ip
}

output "onprem_vpn_eni_id" {
	value = aws_instance.onprem_vpn.primary_network_interface_id
}
