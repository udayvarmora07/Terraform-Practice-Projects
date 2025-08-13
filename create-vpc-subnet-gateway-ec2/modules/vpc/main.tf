resource "aws_vpc" "vpc" {
  cidr_block = var.vpc_cidr_block
  tags = {
    "Name" = "test-vpc" 
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id
  tags = {
    "Name" = "test-igw"
  }
}

resource "aws_subnet" "public-subnet" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.public_subnet_cidr_block
  availability_zone = var.public_subnet_az

  tags = {
    "Name" = "test-public-subnet-1a" 
  }
}

resource "aws_subnet" "private-subnet" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.private_subnet_cidr_block
  availability_zone = var.private_subnet_az

  tags = {
    "Name" = "test-private-subnet-1b"
  }
}

resource "aws_route_table" "public-rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    "Name" = "public-rt" 
  }
}

resource "aws_route_table" "private-rt" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat-gateway.id
  }

  tags = {
    "Name" = "private-rt"
  }
}

resource "aws_route_table_association" "public-association" {
  subnet_id = aws_subnet.public-subnet.id
  route_table_id = aws_route_table.public-rt.id
}

resource "aws_route_table_association" "private-association" {
  route_table_id = aws_route_table.private-rt.id
  subnet_id = aws_subnet.private-subnet.id
}

resource "aws_eip" "name" {
  domain = "vpc"

  tags = {
    "Name" = "elastic-ip"
  }
}

resource "aws_nat_gateway" "nat-gateway" {
  allocation_id = aws_eip.name.id
  subnet_id = aws_subnet.public-subnet.id
  depends_on = [ aws_internet_gateway.igw ]

  tags = {
    "Name" = "test-nat-gateway"
  }
}