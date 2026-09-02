variable "frontend_vms" {
  description = "Map of frontend virtual machines"
  type        = any
}

variable "admin_password" {
  description = "Administrator password for frontend virtual machines"
  type        = string
  sensitive   = true
  default     = null
}