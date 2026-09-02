output "lb_ids" {
  description = "Load balancer IDs keyed by load_balancers map key."
  value = {
    for key, lb in azurerm_lb.lb : key => lb.id
  }
}
