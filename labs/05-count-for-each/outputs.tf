output "count_files_paths" {
  value       = [for file in local_file.count_files : file.filename]
  description = "Count Files Path"
}

output "environment_file_paths" {
  value = { for env, file in local_file.environment_files :
  env => file.filename }
}
