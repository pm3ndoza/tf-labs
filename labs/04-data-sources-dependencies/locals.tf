locals {
  name_prefix       = "${var.project_name}-${var.environment}"
  summary_file_name = "${local.name_prefix}-summary.txt"
}
