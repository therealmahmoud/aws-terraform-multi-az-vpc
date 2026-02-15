# bastion host
resource "aws_instance" "bastion" {
  ami                    = "ami-0c02fb55956c7d316"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.pb_sub.id
  vpc_security_group_ids = [aws_security_group.bastion_sg.id]
  key_name               = "my-key"
  tags = {
    Name = "bastion-host"
  }
}

# EC2
resource "aws_instance" "app" {
  ami                    = "ami-0c02fb55956c7d316"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.pv_sub.id
  vpc_security_group_ids = [aws_security_group.app_sg.id]
  key_name               = "my-key"
  tags = {
    Name = "app-server"
  }
}
