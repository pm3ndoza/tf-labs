# Módulo vpc

Child module responsable de crear la red base para EKS.

## Archivos

```text
main.tf       VPC, subnets, gateways, route tables y asociaciones
variables.tf  inputs de red
outputs.tf    IDs de VPC/subnets y nombre de cluster derivado
versions.tf   versión de Terraform/providers
```

## Recursos principales

- `aws_vpc.this`
- `aws_subnet.public`
- `aws_subnet.private`
- `aws_internet_gateway.internet`
- `aws_eip.nat`
- `aws_nat_gateway.this`
- `aws_route_table.public_route_table`
- `aws_route_table.private_route_table`
- `aws_route_table_association.*`

## Inputs relevantes

- `project_name`
- `environment`
- `region`
- `vpc_cidr`
- `availability_zones`
- `public_subnet_cidrs`
- `private_subnet_cidrs`
- `enable_nat_gateway`
- `single_nat_gateway`

## Outputs

- `vpc_id`
- `public_subnet_ids`
- `private_subnet_ids`
- `cluster_name`

## Notas

Las subnets se crean con `for_each` a partir de `availability_zones` y CIDRs. También se agregan tags compatibles con Kubernetes, load balancers y discovery de Karpenter.
