variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "frontend_instance_type" {
  description = "EC2 instance type for Express frontend"
  type        = string
  default     = "t2.micro"
}

variable "backend_instance_type" {
  description = "EC2 instance type for Flask backend"
  type        = string
  default     = "t2.micro"
}

variable "root_volume_size" {
  description = "EC2 root volume size in GiB"
  type        = number
  default     = 8
}

variable "allowed_ssh_cidr" {
  description = "Your public IP address in CIDR notation for SSH access"
  type        = string
}

variable "frontend_port" {
  description = "Express frontend application port"
  type        = number
  default     = 3000
}

variable "backend_port" {
  description = "Flask backend application port"
  type        = number
  default     = 5000
}

variable "project_name" {
  description = "Project name used for AWS resource tags"
  type        = string
  default     = "Tutedude-Terraform-Part2"
}
