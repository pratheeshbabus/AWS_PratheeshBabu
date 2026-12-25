# Get the latest Ubuntu 24.04 LTS AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

# Flask Backend EC2 Instance
resource "aws_instance" "backend" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.backend_instance_type
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.backend.id]
  key_name                    = "tutedude-aws-key"
  associate_public_ip_address = true

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  user_data = <<-USERDATA
    #!/bin/bash
    set -euxo pipefail

    apt-get update -y
    apt-get install -y docker.io

    systemctl enable --now docker

    mkdir -p /opt/tutedude/backend

    echo '${filebase64("${path.module}/../application/backend/app.py")}' | base64 -d > /opt/tutedude/backend/app.py
    echo '${filebase64("${path.module}/../application/backend/requirements.txt")}' | base64 -d > /opt/tutedude/backend/requirements.txt
    echo '${filebase64("${path.module}/../application/backend/Dockerfile")}' | base64 -d > /opt/tutedude/backend/Dockerfile

    docker build -t tutedude-flask-backend:v1 /opt/tutedude/backend

    docker run -d \
      --name tutedude-flask-backend \
      --restart unless-stopped \
      -p 5000:5000 \
      tutedude-flask-backend:v1
  USERDATA

  tags = {
    Name    = "${var.project_name}-Flask-Backend"
    Project = var.project_name
    Role    = "Backend"
  }
}

# Express Frontend EC2 Instance
resource "aws_instance" "frontend" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.frontend_instance_type
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.frontend.id]
  key_name                    = "tutedude-aws-key"
  associate_public_ip_address = true

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  user_data = <<-USERDATA
    #!/bin/bash
    set -euxo pipefail

    apt-get update -y
    apt-get install -y docker.io

    systemctl enable --now docker

    mkdir -p /opt/tutedude/frontend

    echo '${filebase64("${path.module}/frontend-app.tar.gz")}' | base64 -d | tar -xz -C /opt/tutedude

    docker build -t tutedude-express-frontend:v1 /opt/tutedude/frontend

    docker run -d \
      --name tutedude-express-frontend \
      --restart unless-stopped \
      -p 3000:3000 \
      -e BACKEND_URL="http://${aws_instance.backend.private_ip}:5000" \
      tutedude-express-frontend:v1
  USERDATA

  tags = {
    Name    = "${var.project_name}-Express-Frontend"
    Project = var.project_name
    Role    = "Frontend"
  }

  depends_on = [aws_instance.backend]
}
