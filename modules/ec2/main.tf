data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }

  owners = ["099720109477"] # Ubuntu
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = var.key_name

  tags = {
    Name = var.name
  }

  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get upgrade -y
              apt-get install -y docker.io git
              systemctl start docker
              systemctl enable docker
              git clone ${var.github_repo} /app
              cd /app
              docker build -t streamlit-app .
              docker run -d --restart unless-stopped -p 8501:8501 streamlit-app
              EOF
}

output "instance_public_ip" {
  value = aws_instance.web.public_ip
}
