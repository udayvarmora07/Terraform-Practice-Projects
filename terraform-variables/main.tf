locals {
  Name = "${var.instance_environment}-test-ec2"
}

provider "aws" {
  profile = "aws-ec2"
  region = "ap-south-1"
}

# resource "aws_instance" "test-ec2-uv" {
#   ami = "ami-0f918f7e67a3323f0"
#   instance_type = var.instance_type
#   associate_public_ip_address = var.instance_public_ip_enable
# #   count = var.instance_count
#   tags = {
#     "Environment" = var.instance_environment
#     "Name" = local.Name
#   }
# }

# output "console-log" {
#   value = "public IP: ${aws_instance.test-ec2-uv.public_ip}"
#   sensitive = true
# }

# variable "instance_type" {
#   description = "EC2 Instance Type"
#   type = string
#   default = "t2.micro"
# }

# variable "instance_tags" {
#   description = "EC2 instance tags"
#   type = map(string)
#   default = {
#     "Environment" = "Development"
#   }
# }

# variable "instance_count" {
#   description = "EC2 Instance count"
#   type = number
#   default = 2
# }

# resource "aws_iam_user" "test-user" {
#     count = length(var.aws_iam_user_list)
#     name = var.aws_iam_user_list[count.index]
# }

resource "aws_iam_user" "test-iam-user" {
  for_each = var.aws_iam_user_list
  name = each.value
}

variable "aws_iam_user_list" {
  description = "List of iam users"
  type = set(string)
  default = [ "user1", "user2", "user3" ]
}