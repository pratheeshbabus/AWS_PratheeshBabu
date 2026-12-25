variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "instance_name" {
  description = "EC2 instance name"
  type        = string
  default     = "Tutedude-AWS-Single-EC2"
}

variable "instance_type" {
  description = "EC2 instance type"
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

variable "application_port" {
  description = "Public frontend port"
  type        = number
  default     = 3000
}
