variable "aws_region" {
  description = "AWS region for Industrial IoT infrastructure"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "vpc_cidr" {
  description = "CIDR range for Industrial IoT VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "plc_cidr" {
  description = "Factory PLC network CIDR"
  type        = string
  default     = "192.168.0.0/24"
}
