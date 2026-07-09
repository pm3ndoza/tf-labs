# POC Plataforma EKS

POC de Terraform para construir una base de plataforma EKS en AWS usando bootstrap, ambientes y módulos reutilizables.

## Objetivo

Demostrar una estructura realista de infraestructura como código:

- Bootstrap de backend remoto.
- Ambientes separados.
- Módulos reutilizables.
- VPC.
- IAM.
- EKS.
- IRSA.
- Addons simulados.
- Bucket S3 para state.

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

## Capas

### `bootstrap/backend`

Crea el bucket S3 usado como backend remoto.

### `environments`

Contiene root modules por ambiente. Actualmente:

- `sandbox`: ambiente principal que compone VPC, IAM y EKS.
- `shared`: plantilla heredada/reservada; no está lista para aplicar con los módulos actuales.

### `modules`

Contiene child modules reutilizables:

| Módulo | Responsabilidad |
|---|---|
| `vpc` | VPC, subnets, internet gateway, NAT gateway y route tables |
| `iam` | roles IAM para EKS control plane y nodos |
| `eks` | cluster EKS, node group y access entries |
| `addons` | lista simulada de addons habilitados |
| `irsa` | reservado para IRSA; actualmente vacío |
| `s3-state-bucket` | bucket S3 para state remoto |
| `workloads` | reservado para cargas de trabajo; actualmente vacío |

## Flujo recomendado

Primero crear el backend:

```bash
cd bootstrap/backend
terraform init
terraform plan
terraform apply
```

Luego ejecutar el ambiente:

```bash
cd environments/sandbox
terraform init
terraform validate
terraform plan
terraform apply
```

## Backend remoto

`environments/sandbox/backend.tf` usa backend S3 con:

- bucket S3.
- key por ambiente.
- región.
- cifrado.
- lockfile nativo de S3.

Validá el nombre del bucket y la cuenta AWS antes de ejecutar `terraform init`.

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
| Import | Objetos existentes que se quieran adoptar |
| HCP Terraform | Puede extenderse como workflow remoto |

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
