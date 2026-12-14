output "subnet_id" {
  value = aws_subnet.a.id
}

output "subnet_b_id" {
  value = aws_subnet.b.id
}

output "sg_id" {
  value = aws_security_group.this.id
}
