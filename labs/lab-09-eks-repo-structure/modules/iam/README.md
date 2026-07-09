# Módulo iam simulado

Child module de práctica para representar roles IAM de EKS.

## Estado actual

No crea roles reales. Construye ARNs simulados con un account ID ficticio:

```text
arn:aws:iam::123456789012:role/...
```

## Archivos

```text
main.tf       ARNs simulados
variables.tf  project_name y environment
outputs.tf    cluster_role_arn y node_role_arn
versions.tf   versión de Terraform/providers
```

## Uso

Los ambientes pasan estos outputs al módulo `eks` como si fueran roles IAM reales.
