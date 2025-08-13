resource "aws_vpc" "vpc" {
  cidr_block = var.vpc_cidr_block

  tags = {
    "Name" = "test-vpc-uday"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    "Name" = "test-igw-uday"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.public_subnet_cidr
  availability_zone = "ap-south-1a"

  tags = {
    "Name" = "public-subnet-1a-uday"
  }
}

resource "aws_subnet" "private_subnet" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.private_subnet_cidr
  availability_zone = "ap-south-1b"

  tags = {
    "Name" = "private-subnet-1b-uday"
  }
}

resource "aws_route_table" "public-rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    gateway_id = aws_internet_gateway.igw.id
    cidr_block = "0.0.0.0/0"
  } 

  tags = {
    "Name" = "public-rt-uday"
  }
}

resource "aws_route_table_association" "public-rt-association" {
  route_table_id = aws_route_table.public-rt.id
  subnet_id = aws_subnet.public_subnet.id
}

resource "aws_route_table" "private-rt" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    "Name" = "private-rt-uday"
  }
}

resource "aws_route_table_association" "private-rt-association" {
  route_table_id = aws_route_table.private-rt.id
  subnet_id = aws_subnet.private_subnet.id
}