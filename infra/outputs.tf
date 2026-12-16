output "instance_id" {
  value = module.compute.instance_id
}

output "db_endpoint" {
  value = module.database.endpoint
}

output "instance_private_ip" {
  value = module.compute.private_ip
}

output "db_address" {
  value = module.database.address
}

output "db_port" {
  value = module.database.port
}

output "db_name" {
  value = module.database.name
}

output "db_username" {
  value = module.database.username
}
