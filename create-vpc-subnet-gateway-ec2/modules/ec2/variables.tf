variable "instance_type" {
  description = "ec2 instance type"
  type        = string
}

variable "vpc_id" {
  description = "vpc id"
}

variable "public_subnet_id" {
  description = "public subnet id"
}

variable "private_subnet_id" {
  description = "private subnet id"
}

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
