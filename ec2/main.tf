variable "ami" {
type = string
}

variable "instance_type" {
type = string
default = "t2.micro"
}
variable "name" {
type = string
}
resource "aws_instance" "this" {
ami = var.ami
instance_type = var.instance_type
# AWS provider v6 uses tags_all
tags_all = {
Name = var.name
Author = "lab05"
}
}

output "public_ip" {
value = aws_instance.this.public_ip
}
