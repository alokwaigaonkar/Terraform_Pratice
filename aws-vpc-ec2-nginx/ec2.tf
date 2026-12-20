resource "random_id" "ec2_id" {
  byte_length = 8
}


resource "aws_instance" "nginx-server" {
  ami = "ami-0864a011ed449f3f0"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.nginx-server-public_subnet.id
  vpc_security_group_ids = [aws_security_group.nginx_sg.id]
  associate_public_ip_address = true

  user_data = <<-EOF
        #!/bin/bash
        sudo apt update -y
        sudo apt install -y nginx
        sudo systemctl enable --now nginx

            EOF

  tags = {
    name = "nginxserver-${random_id.ec2_id.hex}"
  }
}