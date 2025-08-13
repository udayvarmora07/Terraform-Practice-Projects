output "public-ec2-id" {
  value = "Public-EC2-Instance-ID: ${aws_instance.public-instance.id}"
}

output "private-ec2-id" {
  value = "Private-EC2-Instance-ID: ${aws_instance.private-instance.id}"
}