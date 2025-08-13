resource "aws_vpc" "vpc" {
  cidr_block = var.vpc_cidr

  tags = {
    "Name" = "test-vpc-uv"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    "Name" = "test-igw-uv"
  }
}

resource "aws_subnet" "public_subnet_1a" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.public_subnet_1a_cidr
  availability_zone = "ap-south-1a"

  tags = {
    "Name" = "public_subnet_1a"
  }
}

resource "aws_subnet" "public_subnet_1b" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.public_subnet_1b_cidr
  availability_zone = "ap-south-1b"

  tags = {
    "Name" = "public_subnet_1b"
  }
}

resource "aws_subnet" "private_subnet_1a" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.private_subnet_1a_cidr
  availability_zone = "ap-south-1a"

  tags = {
    "Name" = "private_subnet_1a"
  }
}

resource "aws_subnet" "private_subnet_1b" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.private_subnet_1b_cidr
  availability_zone = "ap-south-1b"

  tags = {
    "Name" = "private_subnet_1b"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    "Name" = "public_rt"
  }
}

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    "Name" = "private_rt"
  }
}

resource "aws_route_table_association" "private_subnet1a_association" {
  subnet_id = aws_subnet.private_subnet_1a.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "private_subnet1b_association" {
  subnet_id = aws_subnet.private_subnet_1b.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "subnet_1a_association" {
  subnet_id = aws_subnet.public_subnet_1a.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "subnet_1b_association" {
  subnet_id = aws_subnet.public_subnet_1b.id
  route_table_id = aws_route_table.public_rt.id
}