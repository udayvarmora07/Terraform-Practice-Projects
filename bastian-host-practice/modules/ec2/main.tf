resource "aws_key_pair" "key_pair" {
  key_name = "ec2_rsa"
  public_key = file("~/.ssh/ec2_rsa.pub")
}

resource "aws_security_group" "security_group" {
  vpc_id = var.vpc_id

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
  }

  tags = {
    "Name" = "test-sg-uday"
  }
}

resource "aws_instance" "public_instance" {
  subnet_id = var.public_subnet_id
  ami = var.ec2_ami
  instance_type = var.instance_type
  vpc_security_group_ids = [ aws_security_group.security_group.id ]
  key_name = aws_key_pair.key_pair.key_name
  associate_public_ip_address = true

  tags = {
    "Name" = "public-ec2-uday"
  }
}

resource "aws_instance" "private_instance" {
  subnet_id = var.private_subnet_id
  ami = var.ec2_ami
  instance_type = var.instance_type
  vpc_security_group_ids = [ aws_security_group.security_group.id ]
  key_name = aws_key_pair.key_pair.key_name
  associate_public_ip_address = false

  tags = {
    "Name" = "private-ec2-uday"
  }
}