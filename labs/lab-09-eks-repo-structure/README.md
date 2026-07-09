# Labs Terraform Associate 004

Este directorio contiene laboratorios ordenados por tema para estudiar Terraform Associate 004.

Cada lab está pensado para practicar un concepto concreto antes de pasar a la POC más realista de EKS.

---

## Orden sugerido

```text
01-Lab Inicial
02-providers-versions
03-variables-types
04-data-sources-dependencies
05-count-for-each
06-state-management
07-modules
08-HCP
lab-09-eks-repo-structure
```

---

## Qué representa cada lab

| Lab | Tema principal |
|---|---|
| 01 | Primer contacto con Terraform |
| 02 | Providers, versions, locals y outputs |
| 03 | Variables y tipos |
| 04 | Data sources y dependencias |
| 05 | `count`, `for_each`, planes |
| 06 | State management |
| 07 | Módulos |
| 08 | HCP Terraform |
| 09 | Estructura reusable tipo plataforma |

---

## Comandos comunes

```bash
terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
terraform destroy
```

---

## Nota de seguridad

Los labs pueden generar archivos de state o planes locales. Para un repo público, no subir:

```text
terraform.tfstate
terraform.tfstate.backup
tfplan
plan
tfplan.json
.terraform/
```
