resource "aws_vpc" "pathnex_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "Pathnex-VPC"
  }
}

resource "aws_internet_gateway" "pathnex_igw" {
  vpc_id = aws_vpc.pathnex_vpc.id

  tags = {
    Name = "Pathnex-IGW"
  }
}

resource "aws_subnet" "pathnex_public_subnet" {
  vpc_id                  = aws_vpc.pathnex_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "Pathnex-Public-Subnet"
  }
}

resource "aws_route_table" "pathnex_public_rt" {
  vpc_id = aws_vpc.pathnex_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.pathnex_igw.id
  }

  tags = {
    Name = "Pathnex-Public-RT"
  }
}

resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.pathnex_public_subnet.id
  route_table_id = aws_route_table.pathnex_public_rt.id
}

resource "aws_security_group" "pathnex_sg" {
  name        = "pathnex-sg"
  description = "Pathnex Security Group"
  vpc_id      = aws_vpc.pathnex_vpc.id

  ingress {
    description = "SSH"

    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"

    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Pathnex-SG"
  }
}

resource "aws_instance" "PathnexEC2" {

  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.pathnex_public_subnet.id
  vpc_security_group_ids      = [aws_security_group.pathnex_sg.id]
  associate_public_ip_address = true

  key_name = "aws-key"

  tags = {
    Name        = "Pathnex-Server"
    Environment = "Training"
    Owner       = "PathnexStudent"
  }
}