variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome do projeto"
  type        = string
  default     = "devops-project"
}

variable "docker_image" {
  description = "Docker image para deploy"
  type        = string
  default     = "your-registry/flask-app:latest"
}