provider "aws" {
    profile = "aws-ec2"
    region = "ap-south-1"
}

resource "aws_instance" "test-ec2-uday" {
  ami = "ami-0f918f7e67a3323f0"
  instance_type = "t2.micro"
  tags = {
    Name = "test-ec2-by-uday"
  }
}