locals {
  file_name = "${var.project_name}-${var.environment}.txt"

  message = "Terraform created this file for ${random_pet.name.id} in ${var.environment}"
}
