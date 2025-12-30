# Cloud Security Group for cloud VPC
resource "aws_security_group" "cloud_sg" {
	name        = "cloud-vpn-sg"
	description = "Security group for cloud VM"
	vpc_id      = var.cloud_vpc_id
	tags = {
		Name = "Cloud-VPN-SG"
	}
}

# Allow ICMP (ping) from on-prem subnet to cloud VM
resource "aws_security_group_rule" "cloud_sg_icmp" {
	type              = "ingress"
	from_port         = -1
	to_port           = -1
	protocol          = "icmp"
	cidr_blocks       = [var.onprem_cidr]
	description       = "Allow ICMP (ping) from on-prem subnet"
	security_group_id = aws_security_group.cloud_sg.id
}

# Allow SSH from anywhere to cloud VM
resource "aws_security_group_rule" "cloud_sg_ssh" {
	type              = "ingress"
	from_port         = 22
	to_port           = 22
	protocol          = "tcp"
	cidr_blocks       = ["0.0.0.0/0"]
	security_group_id = aws_security_group.cloud_sg.id
}


resource "aws_internet_gateway" "onprem_igw" {
	vpc_id = var.onprem_vpc_id
	tags = { Name = "OnPrem-IGW" }
}

resource "aws_internet_gateway" "cloud_igw" {
	vpc_id = var.cloud_vpc_id
	tags = { Name = "Cloud-IGW" }
}

resource "aws_security_group" "onprem_sg" {
	name        = "onprem-vpn-sg"
	description = "Managed by Terraform"
	vpc_id      = var.onprem_vpc_id
	tags = {
		Name = "OnPrem-VPN-SG"
	}
}

# Ingress rules
resource "aws_security_group_rule" "onprem_sg_ssh" {
	type              = "ingress"
	from_port         = 22
	to_port           = 22
	protocol          = "tcp"
	cidr_blocks       = ["0.0.0.0/0"]
	security_group_id = aws_security_group.onprem_sg.id
}

resource "aws_security_group_rule" "onprem_sg_udp_4500" {
	type              = "ingress"
	from_port         = 4500
	to_port           = 4500
	protocol          = "udp"
	cidr_blocks       = ["0.0.0.0/0"]
	security_group_id = aws_security_group.onprem_sg.id
}

resource "aws_security_group_rule" "onprem_sg_udp_500" {
	type              = "ingress"
	from_port         = 500
	to_port           = 500
	protocol          = "udp"
	cidr_blocks       = ["0.0.0.0/0"]
	security_group_id = aws_security_group.onprem_sg.id
}

resource "aws_security_group_rule" "onprem_sg_icmp" {
	type              = "ingress"
	from_port         = -1
	to_port           = -1
	protocol          = "icmp"
	cidr_blocks       = [var.cloud_cidr]
	description       = "Allow ICMP (ping) from cloud subnet"
	security_group_id = aws_security_group.onprem_sg.id
}

# Egress rule

# Egress rule for onprem SG
resource "aws_security_group_rule" "onprem_sg_egress_all" {
	type              = "egress"
	from_port         = 0
	to_port           = 0
	protocol          = "-1"
	cidr_blocks       = ["0.0.0.0/0"]
	security_group_id = aws_security_group.onprem_sg.id
}

# Egress rule for cloud SG (missing previously)
resource "aws_security_group_rule" "cloud_sg_egress_all" {
	type              = "egress"
	from_port         = 0
	to_port           = 0
	protocol          = "-1"
	cidr_blocks       = ["0.0.0.0/0"]
	security_group_id = aws_security_group.cloud_sg.id
}

