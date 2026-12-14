resource "aws_instance" "app" {
  ami                    = "ami-12345678"
  instance_type          = "t2.micro"
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.sg_id]
}
