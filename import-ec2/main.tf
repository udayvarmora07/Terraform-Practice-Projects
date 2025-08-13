module "ec2-module" {
  source = "./modules/ec2"
  ec2_ami = "ami-0f918f7e67a3323f0"
  ec2_instance_type = "t2.nano"
}