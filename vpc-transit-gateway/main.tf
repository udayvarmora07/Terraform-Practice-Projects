module "vpc-module" {
  source = "./modules/vpc"
  vpc_1_cidr_block = var.vpc_1_cidr_block
  vpc_2_cidr_block = var.vpc_2_cidr_block
  vpc_3_cidr_block = var.vpc_3_cidr_block
}

module "ec2-module" {
  source = "./modules/ec2"
}