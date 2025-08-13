variable "vpc_cidr_block" {
  description = "vpc cidr block"
  type = string
}

variable "ec2_ami" {
  description = "ec2 ami"
  type = string
}

variable "instance_type" {
  description = "ec2 instance type"
  type = string
}