resource "aws_cloudwatch_log_group" "vpc_flow_logs" {
  name              = "/aws/vpc/industrial-iot-flow-logs"
  retention_in_days = 365
  kms_key_id        = aws_kms_key.ecr.arn

  tags = {
    Name    = "industrial-iot-vpc-flow-logs"
    Project = "industrial-iot-platform"
  }
}

resource "aws_iam_role" "vpc_flow_logs" {
  name = "industrial-iot-vpc-flow-logs-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "vpc-flow-logs.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "vpc_flow_logs" {
  name = "industrial-iot-vpc-flow-logs-policy"
  role = aws_iam_role.vpc_flow_logs.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "logs:DescribeLogGroups"
        ]
        Resource = "*"
      },
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = "${aws_cloudwatch_log_group.vpc_flow_logs.arn}:*"
      }
    ]
  })
}

resource "aws_flow_log" "iot_vpc_flow_logs" {
  vpc_id               = aws_vpc.iot_vpc.id
  traffic_type         = "ALL"
  log_destination_type = "cloud-watch-logs"
  log_destination      = aws_cloudwatch_log_group.vpc_flow_logs.arn
  iam_role_arn         = aws_iam_role.vpc_flow_logs.arn

  depends_on = [
    aws_iam_role_policy.vpc_flow_logs
  ]

  tags = {
    Name    = "industrial-iot-vpc-flow-log"
    Project = "industrial-iot-platform"
  }
}
