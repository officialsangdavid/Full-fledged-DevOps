variable "cluster_name" {
  description = "Name of the Kind cluster"
  type        = string
  default     = "pulseboard"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "local"
}