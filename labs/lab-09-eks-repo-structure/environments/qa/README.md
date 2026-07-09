# Ambiente qa

Root module de ejemplo para el ambiente `qa`.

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
terraform.tfvars valores de qa
outputs.tf       outputs agregados de los módulos
versions.tf      versión de Terraform/providers
```

## Característica importante

Este ambiente usa los mismos módulos simulados que `dev` y `prod`, cambiando valores por ambiente mediante `terraform.tfvars`.

## Comandos

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
terraform output
```
