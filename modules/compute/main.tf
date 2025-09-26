resource "aws_security_group" "app_sg" {
  name        = "app-sg-${var.environment}"
  vpc_id      = var.vpc_id
  description = "Allow HTTP and SSH"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["188.82.128.7/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "app" {
  count          = 2
  ami            = data.aws_ami.ubuntu.id
  instance_type  = var.instance_type
  key_name       = var.key_name
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  subnet_id = length(var.subnet_ids) > 0 ? element(var.subnet_ids, count.index % length(var.subnet_ids)) : element(var.network_private_subnet_ids, count.index % length(var.network_private_subnet_ids))

  tags = {
    Name = "app-${var.environment}-${count.index}"
  }
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }
}

output "instance_ids" {
  value = aws_instance.app.*.id
}

output "instance_private_ips" {
  value = aws_instance.app.*.private_ip
}
