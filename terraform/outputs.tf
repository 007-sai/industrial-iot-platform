output "vpc_id" {
  description = "Industrial IoT VPC ID"
  value       = aws_vpc.iot_vpc.id
}

output "private_subnet_id" {
  description = "Private subnet ID"
  value       = aws_subnet.iot_private_subnet.id
}

output "ec2_instance_id" {
  description = "Industrial IoT EC2 instance ID"
  value       = aws_instance.iot_server.id
}

output "ec2_private_ip" {
  description = "Private IP of Industrial IoT server"
  value       = aws_instance.iot_server.private_ip
}

output "ecr_repository_url" {
  description = "ECR repository URL for Industrial IoT application"
  value       = aws_ecr_repository.iot_app.repository_url
}
