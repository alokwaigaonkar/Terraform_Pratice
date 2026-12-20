output "aws-instance-public-ip" {
  value = aws_instance.nginx-server.public_ip
}
output "aws-instance-public-url" {
  value =  "http://${aws_instance.nginx-server.public_ip}"
}