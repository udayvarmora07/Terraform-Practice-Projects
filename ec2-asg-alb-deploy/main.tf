module "ec2-module" {
  source = "./modules/ec2"
  ec2_ami = "ami-0f918f7e67a3323f0"
  instance_type = var.instance_type
  vpc_id = module.vpc-module.vpc_id
  public_subnet_1a_id = module.vpc-module.public_subnet_1a_id
  public_subnet_1b_id = module.vpc-module.public_subnet_1b_id
}

module "vpc-module" {
  source = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  public_subnet_1a_cidr = "12.0.1.0/24"
  public_subnet_1b_cidr = "12.0.2.0/24"
  private_subnet_1a_cidr = "12.0.3.0/24"
  private_subnet_1b_cidr = "12.0.4.0/24"
}

module "rds-module" {
  source = "./modules/rds"
  rds_instance_class = var.rds_instance_class
  rds_engine = var.rds_engine
  db_name = "job_application_form"
  rds_engine_version = var.rds_engine_version
  db_username = var.db_username
  db_password = var.db_password
  private_subnet_1a_id = module.vpc-module.private_subnet_1a_id
  vpc_id = module.vpc-module.vpc_id
  ec2_sg_id = module.ec2-module.ec2_sg_id
  private_subnet_1b_id = module.vpc-module.private_subnet_1b_id
}