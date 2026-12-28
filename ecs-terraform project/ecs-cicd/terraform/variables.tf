variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project" {
  description = "Name prefix for all resources"
  type        = string
  default     = "springboot-ecs"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "github_repo" {
  description = "GitHub repository in owner/repo format, e.g. madhubabu/springboot-app"
  type        = string
}

variable "github_branch" {
  type    = string
  default = "main"
}

variable "container_name" {
  type    = string
  default = "springboot-app"
}

variable "container_port" {
  description = "Port the Spring Boot app listens on"
  type        = number
  default     = 8080
}

variable "task_cpu" {
  type    = number
  default = 512
}

variable "task_memory" {
  type    = number
  default = 1024
}

variable "desired_count" {
  type    = number
  default = 1
}

variable "health_check_path" {
  description = "ALB health check path. Use /actuator/health if Spring Boot Actuator is enabled"
  type        = string
  default     = "/"
}
