module "vpc-module" {
  source = "./modules/vpc"
  vpc_cidr_block = var.vpc_cidr_block
  public_subnet_cidr_block = var.public_subnet_cidr_block
  public_subnet_az = var.public_subnet_az
  private_subnet_cidr_block = var.private_subnet_cidr_block
  private_subnet_az = var.private_subnet_az
}

module "ec2-module" {
  source = "./modules/ec2"
  vpc_id = module.vpc-module.vpc_id
  private_subnet_id = module.vpc-module.private_subnet_id
  public_subnet_id = module.vpc-module.public_subnet_id
  key_name = var.key_name
  security_group_name = var.security_group_name
  instance_type = var.instance_type
  ec2_ami = var.ec2_ami
}