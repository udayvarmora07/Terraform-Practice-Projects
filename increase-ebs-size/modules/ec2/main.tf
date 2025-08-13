resource "aws_key_pair" "ssh-key-pair" {
  key_name = var.ssh_key_pair
  public_key = file("~/.ssh/ec2_rsa.pub")
}

locals {
  ports = [ 22, 80 ]
}

resource "aws_security_group" "security-group" {
    description = "allows ssh and http"

    dynamic "ingress" {
        for_each = toset(local.ports)

        content {
            from_port = ingress.value
            to_port = ingress.value
            protocol = "tcp"
            cidr_blocks = ["0.0.0.0/0"]
        }
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
      "Name" = "test-sg-uv"
    }
}

resource "aws_ebs_volume" "extra_volume" {
  availability_zone = aws_instance.ec2-instance.availability_zone
  size = 15

  tags = {
    "Name" = "extra-volume"
  }
}

resource "aws_volume_attachment" "volume_attachment" {
  device_name = "/dev/sdk"
  volume_id = aws_ebs_volume.extra_volume.id
  instance_id = aws_instance.ec2-instance.id
}

resource "null_resource" "mount_extra_volume" {
  triggers = {
    id = aws_ebs_volume.extra_volume.id
  }

  provisioner "remote-exec" {
    inline = [ "sudo mkfs -t xfs /dev/xvdk", "sudo mkdir /data", "sudo mount /dev/xvdk /data" ]

    connection {
      type = "ssh"
      user = "ubuntu"
      host = aws_instance.ec2-instance.public_ip
      private_key = file("~/.ssh/ec2_rsa")
      timeout = "4m"
    }
  }
}

resource "null_resource" "commands" {
  triggers = {
    "root_volume_size" = var.root_volume_size
  }

  provisioner "remote-exec" {
    inline = [ "sudo growpart /dev/xvda 1", "sudo resize2fs /dev/xvda1" ]

    connection {
      type = "ssh"
      user = "ubuntu"
      host = aws_instance.ec2-instance.public_ip
      private_key = file("~/.ssh/ec2_rsa")
      timeout = "4m"
    }
  }
}

resource "aws_instance" "ec2-instance" {
  ami = var.ec2_ami
  instance_type = var.instance_type
  key_name = aws_key_pair.ssh-key-pair.key_name
  vpc_security_group_ids = [ aws_security_group.security-group.id ]

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = "gp3"
    delete_on_termination = true
    encrypted = true
  }

  provisioner "remote-exec" {
    inline = [ "sudo reboot" ]

    connection {
      type = "ssh"
      host = self.public_ip
      user = "ubuntu"
      private_key = file("~/.ssh/ec2_rsa")
      timeout = "4m"
    }
  }

  user_data = <<-EOF
    #!/bin/bash

    sudo apt update -y
    sudo apt install apache2 -y
    sudo chmod 777 /var/www/html/index.html
    sudo echo "Hostname: $(hostname)" > /var/www/html/index.html
    sudo systemctl restart apache2

    sudo echo "Hello, From UV!" > /home/ubuntu/hello.txt
  EOF

  tags = {
    "Name" = "test-ec2-uv"
  }
}

