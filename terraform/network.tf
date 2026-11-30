resource "aws_vpc" "iot_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true


  tags = {
    Name        = "industrial-iot-vpc"
    Environment = "dev"
    Project     = "industrial-iot-platform"
  }
}

resource "aws_subnet" "iot_private_subnet" {
  vpc_id                  = aws_vpc.iot_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = false


  tags = {
    Name        = "industrial-iot-private-subnet"
    Environment = "dev"
  }
}

resource "aws_security_group" "iot_sg" {
  name        = "industrial-iot-security-group"
  description = "Private access for Industrial IoT server"
  vpc_id      = aws_vpc.iot_vpc.id

  ingress {
    description = "HTTPS from EC2 to VPC endpoints"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    self        = true
  }

  ingress {
    description = "Application access from Client VPN"
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["10.20.0.0/22"]
  }

  egress {
    description = "PLC communication over Siemens S7"
    from_port   = 102
    to_port     = 102
    protocol    = "tcp"
    cidr_blocks = [var.plc_cidr]
  }

  egress {
    description = "HTTPS access to AWS VPC endpoints"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    description     = "HTTPS access to S3 Gateway Endpoint"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list_ids = [aws_vpc_endpoint.s3.prefix_list_id]
  }

  tags = {
    Name    = "industrial-iot-sg"
    Project = "industrial-iot-platform"
  }
}

resource "aws_default_security_group" "default" {
  vpc_id = aws_vpc.iot_vpc.id

  ingress = []
  egress  = []

  tags = {
    Name    = "industrial-iot-default-sg-restricted"
    Project = "industrial-iot-platform"
  }
}
