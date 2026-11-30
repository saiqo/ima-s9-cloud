output "container_ids" {
  description = "IDs of the created containers"
  value       = docker_container.main[*].id
}

output "container_names" {
  description = "Generated names of the created containers"
  value       = docker_container.main[*].name
}

output "container_ports" {
  description = "External ports assigned to each container"
  value       = [for i in range(var.container_number) : var.container_start_port + i]
}
