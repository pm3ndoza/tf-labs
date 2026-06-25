output "name_prefix" {
  description = "Computed name prefix."
  value       = local.name_prefix
}

output "common_tags" {
  description = "Common tags map."
  value       = local.common_tags
}

output "node_group_summary" {
  description = "Example node group summary."
  value       = local.node_group_summary
}

output "config_summary_file" {
  description = "Generated config summary file."
  value       = local_file.config_summary.filename
}

output "owner_label" {
  description = "owner Team value"
  value       = local.owner_label
}
