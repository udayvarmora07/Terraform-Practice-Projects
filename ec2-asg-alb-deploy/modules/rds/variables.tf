variable "rds_instance_class" {
  description = "rds instance class"
  type = string
}

variable "rds_engine" {
  description = "rds engine"
  type = string
}

variable "db_name" {
  description = "db name"
  type = string
}

variable "rds_engine_version" {
  description = "rds engine version"
  type = string
}

variable "db_username" {
  description = "db username"
  type = string
}

variable "db_password" {
  description = "db password"
  type = string
}

variable "private_subnet_1a_id" {
  description = "private subnet 1a id"
}

variable "private_subnet_1b_id" {
  description = "private subnet 1b id"
}

variable "vpc_id" {
  description = "vpc id"
}

variable "ec2_sg_id" {
  description = "ec2 security group id"
}