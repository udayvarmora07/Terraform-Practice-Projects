variable "instance_type" {
  description = "ec2 instance type"
  type = string
}

variable "vpc_cidr" {
  description = "vpc cidr block"
  type = string
}

variable "rds_instance_class" {
  description = "rds instance class"
  type = string
}

variable "rds_engine" {
  description = "rds engine"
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