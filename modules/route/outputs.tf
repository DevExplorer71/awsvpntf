# Route module outputs for debugging
output "cloud_route_table_id" {
	value = aws_route_table.cloud_rt.id
}

output "onprem_route_table_id" {
	value = aws_route_table.onprem_rt.id
}

output "cloud_route_table_assoc_id" {
	value = aws_route_table_association.cloud_assoc.id
}

output "onprem_route_table_assoc_id" {
	value = aws_route_table_association.onprem_assoc.id
}
# Route module outputs
