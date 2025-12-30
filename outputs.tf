output "onprem_public_ip" {
  description = "On-prem EC2 public IP"
  value       = module.ec2.onprem_public_ip
}

output "onprem_private_ip" {
  description = "On-prem EC2 private IP"
  value       = module.ec2.onprem_private_ip
}

output "cloud_public_ip" {
  description = "Cloud EC2 public IP"
  value       = module.ec2.cloud_public_ip
}

output "cloud_private_ip" {
  description = "Cloud EC2 private IP"
  value       = module.ec2.cloud_private_ip
}
