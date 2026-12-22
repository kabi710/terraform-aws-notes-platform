output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs by name"
  value       = { for k, s in aws_subnet.this : k => s.id if local.subnets[k].public }
}

output "private_subnet_ids" {
  description = "Private subnet IDs by name"
  value       = { for k, s in aws_subnet.this : k => s.id if !local.subnets[k].public }
}

output "public_route_table_id" {
  description = "Route table with a route to the internet gateway"
  value       = aws_route_table.public.id
}

output "private_route_table_id" {
  description = "Route table with no route to the internet"
  value       = aws_route_table.private.id
}
