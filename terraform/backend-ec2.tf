resource "aws_instance" "backend" {
  ami                         = var.ami
  instance_type               = "t3.micro"
  key_name                    = var.key_name
  subnet_id                   = aws_subnet.public1.id
  associate_public_ip_address = true

  user_data = file("userdata-backend.sh")

  vpc_security_group_ids = [aws_security_group.backend_sg.id]
  tags = {
    Name = "backend"
  }
}
