output "vpc_id" {
    value = local.vpc_id
    description = "Vpc Id"
}
output "private_subnet_ids" {
    value = local.private_subnet_ids
    description = " list of private subnets"
}
