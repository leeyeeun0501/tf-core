locals {
  namespace     = var.namespace
  instance_name = "app"

  user_data_base64 = base64encode(templatefile(
    "${path.module}/templates/user_data.sh.tpl",
    {
      profile     = "default"
      server_port = var.service_port
      was_port    = 8081
    }
  ))
}