variable "container_image" {
  description = "Docker image to use for the containers"
  type        = string
  default     = "nginx:latest"
}

variable "container_name" {
  description = "Base name used to generate container names"
  type        = string
  default     = "web-nginx"
}

variable "container_memory" {
  description = "Memory limit for each container in MB"
  type        = number
  default     = 256
}

variable "container_privileged" {
  description = "Whether the containers should run in privileged mode"
  type        = bool
  default     = false
}

variable "container_number" {
  description = "Number of containers to spawn"
  type        = number
  default     = 1
}

variable "container_start_port" {
  description = "Starting external port (incremented by 1 for each container)"
  type        = number
  default     = 8000
}

variable "container_internal_port" {
  description = "Internal port"
  type = number
  default = 80
}