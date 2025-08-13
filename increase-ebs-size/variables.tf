variable "instance_type" {
  description = "ec2 instance type"
  type        = string
}

variable "ssh_key_pair" {
  description = "ssh key pair"
  type = string
}

variable "ec2_ami" {
  description = "ec2 ami"
  type = string
}

variable "root_volume_size" {
  description = "ec2 instance root ebs volume size"
  type = number
}