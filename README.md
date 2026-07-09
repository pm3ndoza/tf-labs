# Terraform Associate 004 Labs + POC EKS Platform

Este repositorio reúne dos objetivos:

1. **Labs de estudio para Terraform Associate 004**.
2. **POC reusable de plataforma EKS** usando una estructura realista de Terraform.

La idea es que el repo sirva como fuente para NotebookLM, práctica personal y referencia rápida para repasar conceptos de Terraform con ejemplos reales.

---

## Estructura principal

```text
.
├── labs/
│   ├── 01-Lab Inicial/
│   ├── 02-providers-versions/
│   ├── 03-variables-types/
│   ├── 04-data-sources-dependencies/
│   ├── 05-count-for-each/
│   ├── 06-state-management/
│   ├── 07-modules/
│   ├── 08-HCP/
│   └── lab-09-eks-repo-structure/
└── poc-eks-platform/
```

---

## Cómo usar este repo para estudiar

Flujo recomendado por lab:

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
```

Para limpiar recursos temporales:

```bash
terraform destroy
```

---

## Conceptos cubiertos

| Dominio Terraform Associate 004 | Dónde se practica |
|---|---|
| IaC con Terraform | Todos los labs y POC |
| Terraform Fundamentals | `02-providers-versions`, `poc-eks-platform` |
| Core Workflow | Todos los labs |
| Terraform Configuration | `03`, `04`, `05`, `poc-eks-platform` |
| Terraform Modules | `07-modules`, `lab-09`, `poc-eks-platform/modules` |
| State Management | `06-state-management`, backend S3 en POC |
| Maintain Infrastructure | `fmt`, `validate`, `plan`, refactors |
| HCP Terraform | `08-HCP`, docs de HCP |

---

## Archivos que NO deben subirse si el repo será público

Antes de publicar o compartir, remover o anonimizar:

```text
.terraform/
terraform.tfstate
terraform.tfstate.backup
*.tfvars con datos reales
tfplan
plan
tfplan.json
credenciales
tokens
ARNs reales sensibles
account IDs
nombres de clientes
buckets reales
dominios internos
```

---

## Para NotebookLM

Preguntas útiles:

```text
Explícame cómo este repo cubre cada dominio de Terraform Associate 004.
```

```text
Hazme un quiz de 30 preguntas basado en estos labs.
```

```text
Identifica ejemplos de providers, variables, outputs, locals, data sources, modules, count, for_each y state.
```
