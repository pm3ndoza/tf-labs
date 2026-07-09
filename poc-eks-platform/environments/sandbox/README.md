# Ambiente sandbox

Root module principal de la POC EKS. Este ambiente compone los módulos `vpc`, `iam` y `eks`.

## Archivos

```text
backend.tf       backend remoto S3
providers.tf     configuración del provider AWS
main.tf          composición de módulos
variables.tf     inputs del ambiente
terraform.tfvars valores concretos para sandbox
outputs.tf       outputs del ambiente
versions.tf      versión de Terraform y providers
```

## Qué crea

- VPC con subnets públicas y privadas.
- Internet gateway, NAT gateway y route tables mediante el módulo `vpc`.
- Roles IAM para control plane y node group mediante el módulo `iam`.
- Cluster EKS, node group y access entries mediante el módulo `eks`.

El módulo `addons` está presente en el repositorio, pero la llamada está comentada en `main.tf`.

## Flujo

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
```

Para destruir recursos:

```bash
terraform destroy
```

## Variables importantes

- `project_name`: prefijo lógico del proyecto.
- `environment`: debe ser `sandbox`.
- `region`: región AWS.
- `vpc_cidr`: CIDR de la VPC.
- `availability_zones`: zonas usadas para subnets.
- `public_subnet_cidrs`: CIDR de subnets públicas.
- `private_subnet_cidrs`: CIDR de subnets privadas.
- `eks_version`: versión del cluster EKS.
- `node_instance_types`: tipos de instancia del node group.
- `access_entries`: permisos de acceso al cluster EKS.

## Advertencias

Este ambiente usa recursos reales de AWS y puede generar costos. Revisá cuenta, región, backend y valores de `terraform.tfvars` antes de aplicar.
