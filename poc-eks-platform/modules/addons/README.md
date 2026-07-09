# Módulo addons

Módulo de práctica para representar addons de EKS habilitados.

## Estado actual

Actualmente este módulo no crea recursos AWS. Define una lista local de addons y la expone como output:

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
outputs.tf    output enabled_addons
variables.tf  reservado para inputs futuros
versions.tf   versión de Terraform/providers
```

## Uso esperado

Puede evolucionar para crear recursos `aws_eks_addon`, Helm releases o integraciones como Karpenter. En el ambiente `sandbox`, la llamada a este módulo está comentada.

## Regla de diseño

```text
Documentar como simulado hasta que el módulo cree recursos reales.
```
