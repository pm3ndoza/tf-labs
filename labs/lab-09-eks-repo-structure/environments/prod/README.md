# Ambiente prod

Root module de ejemplo para el ambiente `prod`.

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
terraform.tfvars valores de prod
outputs.tf       outputs agregados de los módulos
versions.tf      versión de Terraform/providers
```

## Característica importante

Aunque se llame `prod`, este ambiente es de práctica. Los módulos generan valores simulados y no crean infraestructura real.

## Comandos

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
terraform output
```
