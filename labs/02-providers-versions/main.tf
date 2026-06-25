resource "random_id" "suffix" {
  byte_length = 4
}

resource "random_pet" "name" {
  length    = 2
  separator = "-"
}

resource "local_file" "provider_notes" {
  filename = "${path.module}/provider-notes.txt"

  content = <<EOT
Terraform provider lab

Random pet: ${random_pet.name.id}
Random suffix: ${random_id.suffix.hex}

This file was created using:
- hashicorp/random
- hashicorp/local
EOT
}
