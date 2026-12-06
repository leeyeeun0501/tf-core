output "workload_lt_user_data_db_nonsensitive" {
  value = module.workload.lt_user_data_db_nonsensitive
}

output "workload_lt_user_data_db_sensitive" {
  value     = module.workload.lt_user_data_db_sensitive
  sensitive = true
}

output "platform" {
  value = module.platform
}