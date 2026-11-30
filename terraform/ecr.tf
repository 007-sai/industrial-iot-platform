resource "aws_ecr_repository" "iot_app" {
  name                 = "industrial-iot-platform"
  image_tag_mutability = "IMMUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "KMS"
    kms_key         = aws_kms_key.ecr.arn
  }

  tags = {
    Name        = "industrial-iot-ecr"
    Environment = "dev"
    Project     = "industrial-iot-platform"
  }
}

resource "aws_ecr_lifecycle_policy" "iot_app" {
  repository = aws_ecr_repository.iot_app.name

  policy = jsonencode({
    rules = [{
      rulePriority = 1
      description  = "Keep only the latest 10 tagged images"
      selection = {
        tagStatus     = "tagged"
        tagPrefixList = ["build-"]
        countType     = "imageCountMoreThan"
        countNumber   = 10
      }
      action = {
        type = "expire"
      }
    }]
  })
}

resource "aws_kms_key" "ecr" {
  description             = "KMS key for Industrial IoT ECR repository"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "EnableAccountRootPermissions"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::706016981019:root"
        }
        Action   = "kms:*"
        Resource = "*"
      }
    ]
  })

  tags = {
    Name    = "industrial-iot-ecr-kms"
    Project = "industrial-iot-platform"
  }
}
