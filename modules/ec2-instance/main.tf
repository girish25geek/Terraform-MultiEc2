# Create VPC (shared for simplicity)
resource "aws_vpc" "this" {
  cidr_block = "10.0.0.0/16"
  tags = { Name = "multi-ec2-vpc" }
}

# Subnet
resource "aws_subnet" "this" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.subnet_cidr
  availability_zone = var.availability_zone
  tags = { Name = "${var.name}-subnet" }
}

# Security Group
resource "aws_security_group" "this" {
  name        = "${var.name}-sg"
  vpc_id      = aws_vpc.this.id
  description = "Allow SSH and HTTP"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.http_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance
resource "aws_instance" "this" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.this.id
  vpc_security_group_ids = [aws_security_group.this.id]
  key_name               = var.key_name
  associate_public_ip_address = true
  tags = { Name = var.name }
}
