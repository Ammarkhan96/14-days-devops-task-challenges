resource "local_file" "app_config" {
  filename = var.filename
  content  = var.content
}