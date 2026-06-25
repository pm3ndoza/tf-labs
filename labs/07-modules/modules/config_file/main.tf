resource "local_file" "this" {
  filename = "${path.module}/${var.project_name}-${var.environment}-module-config.txt"
  content = jsonencode({
    project_name : var.project_name
    environment : var.environment
    content_lines : var.content_lines
    tags : var.tags
    managed_by  = "terraform"
    module_name = "config_file"
  })
}
