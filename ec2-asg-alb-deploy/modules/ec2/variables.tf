variable "ec2_ami" {
  description = "ec2 ami"
  type = string
}

variable "instance_type" {
  description = "ec2 instance type"
  type = string
}

variable "vpc_id" {
  description = "vpc id"
}

variable "public_subnet_1a_id" {
  description = "public subnet 1a id"
}

variable "public_subnet_1b_id" {
  description = "public subnet 1b id"
}