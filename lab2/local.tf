locals {
  container_names = [
    for i in range(var.container_number) : format("%s-%02d", var.container_name, i + 1)
  ]
}