resource "local_file" "count_files" {
  count    = var.flie_count
  filename = "${path.module}/count-file-${count.index}.txt"
  content  = <<EOF
 project name: ${var.project_name}
 index: ${count.index}
EOF
}

resource "local_file" "environment_files" {
  for_each = var.environment_descriptions
  filename = "${path.module}/env-${each.key}.txt"
  content  = <<EOF
  environment: ${each.key}
  description: ${each.value}
EOF
}
