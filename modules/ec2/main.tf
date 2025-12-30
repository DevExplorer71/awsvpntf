resource "aws_instance" "onprem_vpn" {
	ami                         = var.onprem_ami
	instance_type               = var.onprem_instance_type
	subnet_id                   = var.onprem_subnet_id
	vpc_security_group_ids      = [var.onprem_sg_id]
	associate_public_ip_address = true
	key_name                    = var.key_name
	user_data                   = var.onprem_user_data
	source_dest_check           = false
	tags = { Name = "OnPrem-VPN-Device" }
}

resource "aws_instance" "cloud_vm" {
	ami                         = var.cloud_ami
	instance_type               = var.cloud_instance_type
	subnet_id                   = var.cloud_subnet_id
	vpc_security_group_ids      = [var.cloud_sg_id]
	associate_public_ip_address = true
	key_name                    = var.key_name
	source_dest_check           = true
	tags = { Name = "Cloud-VM" }
	lifecycle {
		create_before_destroy = true
	}
}
