resource "aws_instance" "web_server" {
  ami                         = "ami-068c0051b15cdb816"
  associate_public_ip_address = true
  instance_type               = "t2.micro"
  key_name = "my-ec2-key"
  vpc_security_group_ids = [aws_security_group.ping.id, aws_security_group.web_server.id]
  subnet_id              = aws_subnet.public_a.id

  user_data = file("user_data.sh")

  tags = {
    Name = "web-server"
  }
}