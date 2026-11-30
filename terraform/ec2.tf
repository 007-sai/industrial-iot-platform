data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

resource "aws_instance" "iot_server" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  monitoring             = true
  ebs_optimized          = true
  subnet_id              = aws_subnet.iot_private_subnet.id
  vpc_security_group_ids = [aws_security_group.iot_sg.id]
  iam_instance_profile   = aws_iam_instance_profile.iot_profile.name


  associate_public_ip_address = false

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name        = "industrial-iot-server"
    Environment = "dev"
    Project     = "industrial-iot-platform"
  }
}
