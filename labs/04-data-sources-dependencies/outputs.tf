output "summary_file_path" {
  value       = local_file.summary.filename
  description = "Summary file path"
}

output "summary_content_from_data_source" {
  value       = data.local_file.summary_read.content
  description = "summary content from data source"
}

output "random_suffix" {
  value       = random_pet.suffix.id
  description = "suffix"
}
