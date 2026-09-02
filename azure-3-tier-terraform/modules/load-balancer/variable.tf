variable "load_balancers" {
  description = "Map of load balancer configurations"
  type        = any
}

variable "backend_nics" {
  description = "Map of backend network interface associations"
  type        = any
  default     = {}
}