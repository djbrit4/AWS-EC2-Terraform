resource "tls_private_key" "my-ec2-key" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "aws_key_pair" "my-ec2-key" {
  key_name   = "my-ec2-key"
  public_key = tls_private_key.my-ec2-key.public_key_openssh
}

resource "local_file" "private_key_file" {
  filename        = "./my-ec2-key.pem"
  content         = tls_private_key.my-ec2-key.private_key_pem
  file_permission = "0400"
}