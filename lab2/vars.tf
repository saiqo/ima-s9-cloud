variable "container_image" {
  description = "Image docker à utiliser pour les conteneurs"
  type        = string
  default     = "nginx:latest"

  validation {
    condition     = length(trimspace(var.container_image)) > 0
    error_message = "container_image ne peut pas être vide."
  }
}

variable "container_name" {
  description = "Nom de base utilisé pour générer les noms des conteneurs"
  type        = string
  default     = "web-nginx"

  validation {
    condition     = length(trimspace(var.container_name)) > 0
    error_message = "container_name ne peut pas être vide."
  }
}

variable "container_memory" {
  description = "Limite de mémoire pour chaque conteneur en Mo"
  type        = number
  default     = 256

  validation {
    condition     = var.container_memory >= 6 && var.container_memory <= 2048 && var.container_memory == floor(var.container_memory)
    error_message = "container_memory doit être un entier supérieur ou égal à 6 Mo et inférieur ou égal à 2048 Mo)."
  }
}

variable "container_privileged" {
  description = "Mode privilégié ou non"
  type        = bool
  default     = false
}

variable "container_number" {
  description = "Nombre de conteneurs à créer"
  type        = number
  default     = 1

  validation {
    condition     = var.container_number >= 1 && var.container_number == floor(var.container_number)
    error_message = "container_number doit être un entier supérieur ou égal à 1."
  }
}

variable "container_start_port" {
  description = "Port externe (incrémenté de 1 pour chaque conteneur)"
  type        = number
  default     = 8000

  validation {
    condition     = var.container_start_port >= 1 && var.container_start_port <= 65535 && var.container_start_port == floor(var.container_start_port)
    error_message = "container_start_port doit être un port entier compris entre 1 et 65535."
  }
}

variable "container_internal_port" {
  description = "Port interne"
  type = number
  default = 80
}