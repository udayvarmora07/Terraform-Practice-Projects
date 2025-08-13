locals {
  vpc_cidr_blocks = [var.vpc_1_cidr_block, var.vpc_2_cidr_block, var.vpc_3_cidr_block]
  vpc_names = ["test-vpc-1", "test-vpc-2", "test-vpc-3"]
  igw_names = ["test-igw-1", "test-igw-2", "test-igw-3"]
}

resource "aws_vpc" "vpc" {
  for_each = toset(local.vpc_cidr_blocks)
  cidr_block = each.value

  tags = {
    "Name" = local.vpc_names[each.key]
  }
}

resource "aws_internet_gateway" "igw" {
  for_each = toset(local.igw_names)
  vpc_id = aws_vpc.vpc[each.key].id

  tags = {
    "Name" = each.value
  }
}

# resource "aws_vpc" "vpc1" {
#   cidr_block = var.vpc_1_cidr_block

#   tags = {
#     "Name" = "test-vpc-1"
#   }
# }

# resource "aws_vpc" "vpc2" {
#   cidr_block = var.vpc_2_cidr_block

#   tags = {
#     "Name" = "test-vpc-2"
#   }
# }

# resource "aws_vpc" "vpc3" {
#   cidr_block = var.vpc_3_cidr_block

#   tags = {
#     "Name" = "test-vpc-3"
#   }
# }

# resource "aws_internet_gateway" "igw1" {
#   vpc_id = aws_vpc.vpc1.id

#   tags = {
#     "Name" = "test-igw-1"
#   }
# }

# resource "aws_internet_gateway" "igw2" {
#   vpc_id = aws_vpc.vpc2.id

# }