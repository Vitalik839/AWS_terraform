output "instance_ip" {
  value = aws_instance.web.public_ip
}

output "instance_name" {
  value = aws_instance.web.tags["Name"]
}

output "ami_name" {
  value = data.aws_ami.ubuntu.name
}

output "website_url" {
  value = "http://${aws_instance.web.public_ip}:${var.web_port}"
}