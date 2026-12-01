variable "aws_region" {
  description = "Région AWS"
  type        = string

  validation {
    condition     = contains(["eu-west-1", "eu-west-3", "eu-north-1"], var.aws_region)
    error_message = "aws_region doit être une des régions autorisées : eu-west-1, eu-west-3 ou eu-north-1."
  }
}

variable "vpc_id" {
  description = "ID du VPC existant"
  type        = string

  validation {
    condition     = startswith(var.vpc_id, "vpc-")
    error_message = "vpc_id doit commencer par 'vpc-'."
  }
}

variable "subnet_id" {
  description = "ID du subnet dans le VPC"
  type        = string

  validation {
    condition     = startswith(var.subnet_id, "subnet-")
    error_message = "subnet_id doit commencer par 'subnet-'."
  }
}

variable "ami_id" {
  description = "ID de l'AMI à utiliser pour l'instance EC2"
  type        = string

  validation {
    condition     = startswith(var.ami_id, "ami-")
    error_message = "ami_id doit commencer par 'ami-'."
  }
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
  default     = "t2.micro"
}

variable "instance_name" {
  description = "Nom utilisé pour tagger et nommer les ressources (instance, clé, security group)"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Chemin local vers la clé publique SSH"
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "Plage IP autorisée à se connecter en SSH (port 22)"
  type        = string
  default     = "0.0.0.0/0"
}
