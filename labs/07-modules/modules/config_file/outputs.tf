output "file_path" {
  value       = local_file.this.filename
  description = "file path"
}
output "file_content" {
  description = "file content"
  value       = local_file.this.content
}
