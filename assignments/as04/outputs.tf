output "app_endpoint" {
  value = "http://${module.platform.alb["app"].dns_name}"
}