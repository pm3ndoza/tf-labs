resource "local_file" "application_config" {
  filename = "${path.module}/${var.project_name}-${var.environment}-config.txt"
  content  = <<EOF
    project_name : ${var.project_name}
    environment: ${var.environment}
    managed_by = terraform
EOF
}
# moved {
#   from = local_file.app_config
#   to   = local_file.application_config
# }
