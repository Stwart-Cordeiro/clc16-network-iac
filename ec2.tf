#resource "aws_security_group" "security_group_clc_vpc" {
#  name        = "security-group-clc-vpc"
#  description = "Allow HTTP and SSH"
#  vpc_id      = aws_vpc.clc_vpc.id

#  ingress {
#    description = "HTTP"
#    from_port   = 80
#    to_port     = 80
#    protocol    = "tcp"
#    cidr_blocks = ["0.0.0.0/0"]
#  }

#  ingress {
#    description = "SSH"
#    from_port   = 22
#    to_port     = 22
#    protocol    = "tcp"
#    cidr_blocks = ["0.0.0.0/0"]
#  }

#  egress {
#    from_port   = 0
#    to_port     = 0
#    protocol    = "-1"
#    cidr_blocks = ["0.0.0.0/0"]
#  }

#  tags = {
#    Name = "security-group-clc-vpc"
#  }
#}

#data "aws_ami" "amazon_linux_2" {
#  most_recent = true
#  owners      = ["amazon"]
#
#  filter {
#    name   = "name"
#    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
#  }
#
#  filter {
#    name   = "state"
#    values = ["available"]
#  }
#}

#resource "aws_instance" "ec2_instance_1a" {
#  ami                         = data.aws_ami.amazon_linux_2.id
#  instance_type               = "t2.micro"
#  subnet_id                   = aws_subnet.public_subnet_1a.id
#  vpc_security_group_ids      = [aws_security_group.security_group_clc_vpc.id]
#  associate_public_ip_address = true

#  user_data = <<-EOF
#              #!/bin/bash
#              yum update -y
#              yum install -y httpd
#              systemctl start httpd
#              systemctl enable httpd
#              echo "CHEGUEI ATÉ AQUI - Stwart Douglas - CLC 16" > /var/www/html/index.html
#              EOF
#
#  tags = {
#    Name = "ec2-instance-1a"
#  }
#}