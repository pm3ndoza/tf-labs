# Lab 09 - Estructura de repositorio EKS

Este lab muestra una estructura Terraform multiambiente orientada a una plataforma EKS.

Los módulos de este lab son simulados: no crean infraestructura real en AWS. Sirven para practicar composición de módulos, separación por ambientes y contratos mediante inputs/outputs antes de pasar a la POC real ubicada en `poc-eks-platform`.

## Objetivo

Entender cómo separar responsabilidades en un repositorio de infraestructura:

```text
environments = root modules por ambiente
modules     = child modules reutilizables
```

## Estructura

```text
.
├── environments/
│   ├── dev/
│   ├── qa/
│   ├── prod/
│   └── shared/
└── modules/
    ├── addons/
    ├── eks/
    ├── iam/
    ├── irsa/
    ├── vpc/
    └── workloads/
```

## Qué hace

Los ambientes `dev`, `qa` y `prod` componen estos módulos:

```text
vpc     = devuelve un VPC ID y subnets privadas simuladas
iam     = devuelve ARNs IAM simulados
eks     = devuelve nombre y endpoint simulado de cluster
addons  = devuelve una lista de addons simulados
```

Los directorios `shared`, `irsa` y `workloads` están reservados como puntos de extensión.

## Conceptos

- Separación entre bootstrap y ambientes.
- Root modules que componen child modules.
- Módulos reutilizables para VPC, IAM, EKS, addons e IRSA.
- Variables por ambiente mediante `terraform.tfvars`.
- Outputs como contrato entre módulos.
- Simulación de infraestructura sin crear recursos cloud.

## Comandos

Ejemplo con `dev`:

```bash
cd environments/dev
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
terraform output
```

## Regla de diseño

```text
Un environment debe componer módulos.
Un module debe encapsular una responsabilidad reutilizable.
Los outputs son el contrato entre capas.
```
