variable "backend_vms" {
  description = "Map of backend virtual machines"
  type        = any
}

variable "admin_password" {
  description = "Administrator password for backend virtual machines"
  type        = string
  sensitive   = true
  default     = null
}