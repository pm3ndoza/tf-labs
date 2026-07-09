# Ambiente dev

Root module de ejemplo para el ambiente `dev`.

## Qué compone

```text
module.vpc
module.iam
module.eks
module.addons
```

## Archivos

```text
main.tf          llamadas a módulos
variables.tf     inputs del ambiente
terraform.tfvars valores de dev
outputs.tf       outputs agregados de los módulos
versions.tf      versión de Terraform/providers
```

## Característica importante

Este ambiente no crea infraestructura real. Los módulos devuelven valores simulados para practicar estructura, dependencias entre módulos y outputs.

## Comandos

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
terraform output
```
