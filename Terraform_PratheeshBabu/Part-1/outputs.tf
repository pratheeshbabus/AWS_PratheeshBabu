output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.tutedude_ec2.id
}

output "instance_public_ip" {
  description = "Public IPv4 address of EC2"
  value       = aws_instance.tutedude_ec2.public_ip
}

output "instance_public_dns" {
  description = "Public DNS name of EC2"
  value       = aws_instance.tutedude_ec2.public_dns
}

output "application_url" {
  description = "Tutedude frontend application URL"
  value       = "http://${aws_instance.tutedude_ec2.public_ip}:${var.application_port}"
}
