resource "docker_image" "main" {
  name         = var.container_image
  keep_locally = true
}

resource "docker_container" "main" {
  count = var.container_number

  name       = format("%s-%02d", var.container_name, count.index + 1)
  image      = docker_image.main.image_id
  memory     = var.container_memory
  privileged = var.container_privileged

  ports {
    external = var.container_start_port + count.index
    internal = var.container_internal_port
  }
}
