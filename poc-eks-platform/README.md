# POC EKS Platform

Repositorio de prueba para construir una plataforma EKS reusable con Terraform.

---

## Objetivo

Demostrar una estructura realista de infraestructura como código para AWS/EKS:

- Bootstrap de backend remoto.
- Ambientes separados.
- Módulos reutilizables.
- VPC.
- IAM.
- EKS.
- IRSA.
- Addons.
- Workloads.
- Bucket S3 para state.

---

## Estructura

```text
poc-eks-platform/
├── bootstrap/
│   └── backend/
├── environments/
│   ├── sandbox/
│   └── shared/
└── modules/
    ├── addons/
    ├── eks/
    ├── iam/
    ├── irsa/
    ├── s3-state-bucket/
    ├── vpc/
    └── workloads/
```

---

## Capas

### bootstrap

Crea recursos necesarios antes de usar backend remoto.

### environments

Contiene root modules por ambiente.

### modules

Contiene child modules reutilizables.

---

## Flujo recomendado

Primero bootstrap:

```bash
cd bootstrap/backend
terraform init
terraform plan
terraform apply
```

Luego ambiente:

```bash
cd environments/sandbox
terraform init
terraform validate
terraform plan
terraform apply
```

---

## Conceptos de examen

| Concepto | Dónde verlo |
|---|---|
| Backend remoto | `bootstrap/backend`, `environments/*/backend.tf` |
| Providers | `providers.tf` |
| Modules | `modules/*` |
| Variables | `variables.tf`, `terraform.tfvars` |
| Outputs | `outputs.tf` |
| State | Backend S3 |
| for_each | IAM attachments, recursos repetibles |
| Data/resource | Módulos de infraestructura |
| Import | EKS access entries u objetos existentes |
| HCP Terraform | Puede extenderse como workflow remoto |

---

## Seguridad

Antes de hacer público el repo, remover o anonimizar:

```text
terraform.tfstate
terraform.tfvars reales
account IDs
ARNs reales
buckets reales
nombres internos
dominios
secrets
```
