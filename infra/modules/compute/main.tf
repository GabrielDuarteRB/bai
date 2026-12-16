resource "aws_key_pair" "deploy" {
  key_name   = "bai-deploy"
  public_key = var.public_key
}

resource "aws_instance" "app" {
  ami                    = "ami-ubuntu2404-amd64"
  instance_type          = "t2.micro"
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.sg_id]
  key_name               = aws_key_pair.deploy.key_name
}
