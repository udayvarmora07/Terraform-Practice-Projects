variable "key_name" {
  description = "ssh key name"
  type        = string
}

variable "security_group_name" {
  description = "security group name"
  type        = string
}

variable "ec2_ami" {
  description = "ami image id"
  type        = string
}

variable "instance_type" {
  description = "ec2 instance type"
  type = string
}

variable "vpc_cidr_block" {
  description = "vpc cidr block"
  type = string
}

variable "public_subnet_cidr_block" {
  description = "public subnet cidr block"
  type = string
}

variable "public_subnet_az" {
  description = "public subnet az"
  type = string
}

variable "private_subnet_cidr_block" {
  description = "private subnet cidr block"
  type = string
}

variable "private_subnet_az" {
  description = "private subnet az"
  type = string
}