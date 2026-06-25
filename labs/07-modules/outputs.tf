output "file_path" {
  value       = module.config_file.file_path
  description = "file path"
}
output "file_content" {
  description = "file content"
  value       = module.config_file.file_content
}
