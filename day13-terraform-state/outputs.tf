output "dev_file" {
  value = module.dev_environment.file_path
}

output "production_file" {
  value = module.production_environment.file_path
}