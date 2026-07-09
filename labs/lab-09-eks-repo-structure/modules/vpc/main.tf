locals {
  name_prefix = "${var.project_name}-${var.environment}"

  vpc_id = "vpc-${local.name_prefix}"

  private_subnet_ids = [
    "subnet-${local.name_prefix}-private-a",
    "subnet-${local.name_prefix}-private-b",
    "subnet-${local.name_prefix}-private-c"
  ]
}
