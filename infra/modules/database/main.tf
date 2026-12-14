resource "aws_db_subnet_group" "this" {
  name       = "app-db"
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "this" {
  identifier             = "app-db"
  engine                 = "mysql"
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  db_name                = "app"
  username               = "admin"
  password               = var.db_password
  skip_final_snapshot    = true
  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [var.sg_id]
}
