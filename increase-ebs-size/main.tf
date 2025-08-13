module "ec2-module" {
  source = "./modules/ec2"
  instance_type = var.instance_type
  ssh_key_pair = var.ssh_key_pair
  ec2_ami = var.ec2_ami
  root_volume_size = var.root_volume_size
}