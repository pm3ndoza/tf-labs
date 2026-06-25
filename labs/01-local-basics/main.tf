resource "random_pet" "name" {
  length    = 3
  separator = "-"
}

resource "local_file" "example" {
  filename = "${path.module}/${local.file_name}"
  content  = local.message
}
