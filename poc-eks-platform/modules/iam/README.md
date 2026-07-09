# Módulo iam

Child module responsable de crear roles IAM mínimos para EKS.

## Archivos

```text
main.tf       roles y policy attachments
variables.tf  inputs del módulo
outputs.tf    ARNs de roles
versions.tf   versión de Terraform/providers
```

## Recursos principales

- `aws_iam_role.cluster_role`
- `aws_iam_role.node_role`
- `aws_iam_role_policy_attachment.cluster_policy`
- `aws_iam_role_policy_attachment.node_policy`

## Policies usadas

```text
AmazonEKSClusterPolicy
AmazonEKSWorkerNodePolicy
AmazonEC2ContainerRegistryReadOnly
AmazonEKS_CNI_Policy
```

## Outputs

- `cluster_role_arn`
- `node_role_arn`

## Relación con otros módulos

`environments/sandbox` pasa estos ARNs al módulo `eks`.
