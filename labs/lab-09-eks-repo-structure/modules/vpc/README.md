# Módulo vpc simulado

Child module de práctica para representar una capa de red.

## Estado actual

No crea recursos AWS. Define locals y expone:

- `vpc_id`
- `private_subnet_ids`

## Archivos

```text
main.tf       valores simulados de VPC y subnets
variables.tf  project_name, environment y region
outputs.tf    outputs consumidos por environments
versions.tf   versión de Terraform/providers
```

## Uso

Los ambientes `dev`, `qa` y `prod` consumen este módulo y pasan sus outputs al módulo `eks`.
