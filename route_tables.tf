# Public Route Table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "public-rt"
  }
}


# Public route to Internet Gateway
resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.gw.id
}


# Associate public subnets
resource "aws_route_table_association" "public_a_assoc" {
  subnet_id      = aws_subnet.pb_sub.id
  route_table_id = aws_route_table.public_rt.id
}


resource "aws_route_table_association" "public_b_assoc" {
  subnet_id      = aws_subnet.pb_sub2.id
  route_table_id = aws_route_table.public_rt.id
}


# Elastic IP for NAT Gateway
resource "aws_eip" "nat_eip" {
  domain = "vpc"
}


# NAT Gateway (public subnet 1)
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.pb_sub.id
  depends_on    = [aws_internet_gateway.gw]
  tags = {
    Name = "nat-gateway"
  }
}


# Private Route Table
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "private-rt"
  }
}


# Private route to NAT Gateway
resource "aws_route" "private_nat" {
  route_table_id         = aws_route_table.private_rt.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat.id
}

