output "vpc_id" {
  value = aws_vpc.vpc.id
}

output "public_subnet_ids" {
  value = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  value = aws_subnet.private[*].id
}

output "nat_gateway_ids" {
  value = aws_nat_gateway.nat[*].id
}

output "internet_gateway_id" {
  value = aws_internet_gateway.igw.id
}

output "public_route_table_id" {
  value = aws_route_table.public.id
}

output "private_route_table_id" {
  value = aws_route_table.private.id
}

output "public_route_table_association_ids" {
  value = aws_route_table_association.public[*].id
}

output "private_route_table_association_ids" {
  value = aws_route_table_association.private[*].id
}

output "nat_eip_ids" {
  value = aws_eip.nat_eip[*].id
}

output "vpc_cidr_block" {
  value = aws_vpc.vpc.cidr_block
}