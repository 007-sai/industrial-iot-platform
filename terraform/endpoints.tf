resource "aws_vpc_endpoint" "ssm" {
  vpc_id              = aws_vpc.iot_vpc.id
  service_name        = "com.amazonaws.ap-south-1.ssm"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.iot_private_subnet.id]
  security_group_ids  = [aws_security_group.iot_sg.id]
  private_dns_enabled = true

  tags = {
    Name = "industrial-iot-ssm-endpoint"
  }
}

resource "aws_vpc_endpoint" "ssmmessages" {
  vpc_id              = aws_vpc.iot_vpc.id
  service_name        = "com.amazonaws.ap-south-1.ssmmessages"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.iot_private_subnet.id]
  security_group_ids  = [aws_security_group.iot_sg.id]
  private_dns_enabled = true

  tags = {
    Name = "industrial-iot-ssmmessages-endpoint"
  }
}

resource "aws_vpc_endpoint" "ec2messages" {
  vpc_id              = aws_vpc.iot_vpc.id
  service_name        = "com.amazonaws.ap-south-1.ec2messages"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.iot_private_subnet.id]
  security_group_ids  = [aws_security_group.iot_sg.id]
  private_dns_enabled = true

  tags = {
    Name = "industrial-iot-ec2messages-endpoint"
  }
}

resource "aws_vpc_endpoint" "ecr_api" {
  vpc_id              = aws_vpc.iot_vpc.id
  service_name        = "com.amazonaws.ap-south-1.ecr.api"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.iot_private_subnet.id]
  security_group_ids  = [aws_security_group.iot_sg.id]
  private_dns_enabled = true

  tags = {
    Name = "industrial-iot-ecr-api-endpoint"
  }
}

resource "aws_vpc_endpoint" "ecr_dkr" {
  vpc_id              = aws_vpc.iot_vpc.id
  service_name        = "com.amazonaws.ap-south-1.ecr.dkr"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = [aws_subnet.iot_private_subnet.id]
  security_group_ids  = [aws_security_group.iot_sg.id]
  private_dns_enabled = true

  tags = {
    Name = "industrial-iot-ecr-dkr-endpoint"
  }
}

resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.iot_vpc.id
  service_name      = "com.amazonaws.ap-south-1.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [aws_vpc.iot_vpc.default_route_table_id]

  tags = {
    Name = "industrial-iot-s3-endpoint"
  }
}
