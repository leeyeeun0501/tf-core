output "module" {
  value = {
    workload = module.workload
    platform = module.platform
    network  = module.network
  }
}

output "app_endpoint" {
  value = "http://${module.platform.lb.dns_name}"
}