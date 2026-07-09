# Módulo eks

Child module responsable de crear el cluster EKS, un node group administrado y access entries.

## Archivos

```text
main.tf       aws_eks_cluster, aws_eks_node_group y access entries
variables.tf  inputs del módulo
outputs.tf    nombre y endpoint del cluster
versions.tf   versión de Terraform/providers
```

## Recursos principales

- `aws_eks_cluster.this`
- `aws_eks_node_group.default`
- `aws_eks_access_entry.this`
- `aws_eks_access_policy_association.this`

## Inputs relevantes

- `project_name`
- `environment`
- `region`
- `cluster_role_arn`
- `node_role_arn`
- `private_subnet_ids`
- `eks_version`
- `node_instance_types`
- `access_entries`

## Outputs

- `cluster_name`
- `cluster_endpoint`

## Notas

El cluster usa `authentication_mode = "API"` y publica el endpoint de forma pública. Revisá esa decisión antes de usar este módulo fuera de una POC.
