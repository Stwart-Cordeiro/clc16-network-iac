resource "aws_flow_log" "clc_vpc_flow_log" {
  log_destination      = "arn:aws:s3:::terraform-state-stwart-clc-16-545454455192-us-east-1-an"
  log_destination_type = "s3"
  traffic_type         = "ALL"
  vpc_id               = aws_vpc.clc_vpc.id
}

resource "aws_default_security_group" "clc_vpc_default_sg" {
  vpc_id = aws_vpc.clc_vpc.id
  tags = {
    Name = "${var.vpc_name}-${var.env}-default-sg"
  }
}

resource "aws_vpc" "clc_vpc" {
  cidr_block       = "172.16.0.0/16"
  instance_tenancy = "default"
  tags = {
    Name = "${var.vpc_name}-${var.env}"
  }
}

resource "aws_subnet" "public_subnet_1a" {
  vpc_id            = aws_vpc.clc_vpc.id
  cidr_block        = "172.16.1.0/24"
  availability_zone = "us-east-1a"
  tags = {
    Name = "${var.pub_subnet_1a_name}-${var.env}"
  }
}

resource "aws_subnet" "private_subnet_1a" {
  vpc_id            = aws_vpc.clc_vpc.id
  cidr_block        = "172.16.10.0/24"
  availability_zone = "us-east-1a"
  tags = {
    Name = "${var.priv_subnet_1a_name}-${var.env}"
  }
}

resource "aws_subnet" "private_subnet_1c" {
  vpc_id            = aws_vpc.clc_vpc.id
  cidr_block        = "172.16.20.0/24"
  availability_zone = "us-east-1c"
  tags = {
    Name = "${var.priv_subnet_1c_name}-${var.env}"
  }
}

resource "aws_subnet" "public_subnet_1c" {
  vpc_id            = aws_vpc.clc_vpc.id
  cidr_block        = "172.16.30.0/24"
  availability_zone = "us-east-1c"
  tags = {
    Name = "${var.pub_subnet_1c_name}-${var.env}"
  }
}

resource "aws_internet_gateway" "igw_clc_vpc" {
  vpc_id = aws_vpc.clc_vpc.id
  tags = {
    Name = "igw-clc-vpc"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.clc_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw_clc_vpc.id
  }

  tags = {
    Name = "public-rt"
  }
}

resource "aws_route_table_association" "rt_public_association_subnet_1a" {
  subnet_id      = aws_subnet.public_subnet_1a.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "rt_public_association_subnet_1c" {
  subnet_id      = aws_subnet.public_subnet_1c.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_eip" "eip_nat_gw_1a" {
  domain = "vpc"
  tags = {
    Name = "eip-nat-gw-1a"
  }
}

resource "aws_eip" "eip_nat_gw_1c" {
  domain = "vpc"
  tags = {
    Name = "eip-nat-gw-1c"
  }
}

resource "aws_nat_gateway" "nat_gw_1a" {
  allocation_id = aws_eip.eip_nat_gw_1a.id
  subnet_id     = aws_subnet.public_subnet_1a.id
  tags = {
    Name = "nat-gw-1a"
  }
  depends_on = [aws_internet_gateway.igw_clc_vpc]
}

resource "aws_nat_gateway" "nat_gw_1c" {
  allocation_id = aws_eip.eip_nat_gw_1c.id
  subnet_id     = aws_subnet.public_subnet_1c.id
  tags = {
    Name = "nat-gw-1c"
  }
  depends_on = [aws_internet_gateway.igw_clc_vpc]
}

resource "aws_route_table" "private_rt_1a" {
  vpc_id = aws_vpc.clc_vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw_1a.id
  }
  tags = {
    Name = "private-rt-1a"
  }
}

resource "aws_route_table" "private_rt_1c" {
  vpc_id = aws_vpc.clc_vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw_1c.id
  }
  tags = {
    Name = "private-rt-1c"
  }
}

resource "aws_route_table_association" "rt_private_association_subnet_1a" {
  subnet_id      = aws_subnet.private_subnet_1a.id
  route_table_id = aws_route_table.private_rt_1a.id
}

resource "aws_route_table_association" "rt_private_association_subnet_1c" {
  subnet_id      = aws_subnet.private_subnet_1c.id
  route_table_id = aws_route_table.private_rt_1c.id
}