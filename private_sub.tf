# First private subnet
resource "aws_subnet" "pv_sub" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.101.0/24"
  availability_zone = "us-east-1a~"
  tags = {
    Name = "pv_sub"
  }
}

# Second private subnet
resource "aws_subnet" "pv_sub2" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.102.0/24"
  availability_zone = "us-east-1b"
  tags = {
    Name = "pv_sub2"
  }
}
