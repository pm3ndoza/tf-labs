

resource "random_pet" "suffix" {
  length    = 2
  separator = "-"

}

resource "local_file" "summary" {
  filename = "${path.module}/${local.summary_file_name}"
  content  = <<EOF
  project : ${var.project_name}
  environmet: ${var.environment}
  suffix: ${random_pet.suffix.id}
EOF
}


data "local_file" "summary_read" {
  filename = local_file.summary.filename
}

