output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.clc_vpc.id
}

output "subnet_id" {
  description = "The ID of the subnet"
  value       = aws_subnet.public_subnet_1a.id
}

output "subnet_id_1c" {
  description = "The ID of the subnet"
  value       = aws_subnet.public_subnet_1c.id
}

output "subnet_id_private_1a" {
  description = "The ID of the subnet"
  value       = aws_subnet.private_subnet_1a.id
}

output "subnet_id_private_1c" {
  description = "The ID of the subnet"
  value       = aws_subnet.private_subnet_1c.id
}

output "internet_gateway_id" {
  description = "The ID of the internet gateway"
  value       = aws_internet_gateway.igw_clc_vpc.id
}

output "public_rt_id" {
  description = "The ID of the public route table"
  value       = aws_route_table.public_rt.id
}

output "rt_public_association_subnet_1a_id" {
  description = "The ID of the public route table association"
  value       = aws_route_table_association.rt_public_association_subnet_1a.id
}

output "rt_public_association_subnet_1c_id" {
  description = "The ID of the public route table association"
  value       = aws_route_table_association.rt_public_association_subnet_1c.id
}

output "rt_private_association_subnet_1a_id" {
  description = "The ID of the private route table association"
  value       = aws_route_table_association.rt_private_association_subnet_1a.id
}

output "rt_private_association_subnet_1c_id" {
  description = "The ID of the private route table association"
  value       = aws_route_table_association.rt_private_association_subnet_1c.id
}

output "eip_nat_gw_1a_id" {
  description = "The ID of the elastic IP"
  value       = aws_eip.eip_nat_gw_1a.id
}

output "eip_nat_gw_1c_id" {
  description = "The ID of the elastic IP"
  value       = aws_eip.eip_nat_gw_1c.id
}

output "nat_gw_1a_id" {
  description = "The ID of the NAT gateway"
  value       = aws_nat_gateway.nat_gw_1c.id
}

output "nat_gw_1c_id" {
  description = "The ID of the NAT gateway"
  value       = aws_nat_gateway.nat_gw_1c.id
}

#output "ec2_public_ip" {
#  description = "IP público da EC2 (abra http://IP no navegador)"
#  value       = aws_instance.ec2_instance_1a.public_ip
#}