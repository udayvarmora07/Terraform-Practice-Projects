variable "vpc_cidr_block" {
  description = "vpc cidr block"
  type        = string
}

variable "public_subnet_cidr_block" {
  description = "public subnet cidr block"
  type        = string
}

variable "public_subnet_az" {
  description = "public subnet az"
  type        = string
}

variable "private_subnet_cidr_block" {
  description = "private subnet cidr block"
  type        = string
}

variable "private_subnet_az" {
  description = "private subnet az"
  type        = string
}
