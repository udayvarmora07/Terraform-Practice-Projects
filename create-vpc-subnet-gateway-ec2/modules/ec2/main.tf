resource "aws_key_pair" "ssh-key-pair" {
  key_name = var.key_name
  public_key = file("~/.ssh/ec2_rsa.pub")
}

resource "aws_security_group" "test-sg" {
  name = var.security_group_name
  description = "allows ssh"
  vpc_id = var.vpc_id

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "allows ssh"
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
  }

  tags = {
    "Name" = "test-sg"
  }
}

resource "aws_instance" "public-instance" {
  ami = var.ec2_ami
  instance_type = var.instance_type
  subnet_id = var.public_subnet_id
  key_name = aws_key_pair.ssh-key-pair.key_name
  security_groups = [ aws_security_group.test-sg.id ]
  associate_public_ip_address = true

  tags = {
    "Name" = "test-public-ec2"
  }
}

resource "aws_instance" "private-instance" {
  ami = var.ec2_ami
  instance_type = var.instance_type
  subnet_id = var.private_subnet_id
  security_groups = [ aws_security_group.test-sg.id ]
  key_name = aws_key_pair.ssh-key-pair.key_name
  associate_public_ip_address = false

  tags = {
    "Name" = "test-private-ec2"
  }
}