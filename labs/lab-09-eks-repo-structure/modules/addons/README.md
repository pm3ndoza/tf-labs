# Módulo addons simulado

Child module de práctica para representar addons de EKS.

## Estado actual

No crea recursos reales. Devuelve una lista local de addons:

```text
vpc-cni
coredns
kube-proxy
ebs-csi-driver
karpenter
```

## Archivos

```text
main.tf       lista local de addons
variables.tf  project_name, environment, cluster_name y cluster_endpoint
outputs.tf    output enabled_addons
versions.tf   versión de Terraform/providers
```

## Uso

Los ambientes usan este módulo después de `eks` para practicar cómo pasar outputs de un módulo como inputs de otro.
