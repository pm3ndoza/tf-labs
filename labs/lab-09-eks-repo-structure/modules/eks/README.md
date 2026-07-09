# Módulo eks simulado

Child module de práctica para representar un cluster EKS.

## Estado actual

No crea un cluster real. Genera valores simulados:

- `cluster_name`
- `cluster_endpoint`

## Archivos

```text
main.tf       nombre y endpoint simulados
variables.tf  inputs de red e IAM
outputs.tf    outputs del cluster
versions.tf   versión de Terraform/providers
```

## Uso

Este módulo recibe outputs de `vpc` e `iam`, y entrega datos al módulo `addons`.
