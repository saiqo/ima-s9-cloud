resource "docker_image" "main" {
  name         = var.container_image
  keep_locally = true
}

resource "docker_container" "main" {
  count = var.container_number

  name       = local.container_names[count.index]
  hostname   = local.container_names[count.index]
  image      = docker_image.main.image_id
  memory     = var.container_memory
  privileged = var.container_privileged

  ports {
    external = var.container_start_port + count.index
    internal = 80
  }

  upload {
    file    = "/usr/share/nginx/html/index.html"
    content = "<h1>Container hostname: ${local.container_names[count.index]}</h1>\n"
  }
}
