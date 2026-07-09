# Índice para NotebookLM

Este archivo orienta a NotebookLM sobre cómo interpretar el repositorio. El contenido combina laboratorios de estudio para Terraform Associate 004 y una POC AWS/EKS con módulos reutilizables.

## Mapa del repositorio

```text
README.md
  visión general del repositorio, flujo de estudio y advertencias de seguridad.

labs/
  ejercicios progresivos de Terraform.

poc-eks-platform/
  POC de plataforma EKS con bootstrap, ambientes y módulos.
```

## Labs

```text
labs/01-local-basics
  workflow básico, root module, state local, provider local y random.

labs/02-providers-versions
  required_providers, constraints de versión, lock file, outputs y locals.

labs/03-variables-types
  variables, tipos complejos, validaciones, locals, tfvars y jsonencode.

labs/04-data-sources-dependencies
  data sources, resources, referencias y dependencias implícitas/explicitas.

labs/05-count-for-each
  repetición con count y for_each usando recursos local_file.

labs/06-state-management
  terraform.tfstate, state list/show/rm, import, drift y planes JSON.

labs/07-modules
  root module, child module, inputs, outputs y alcance de variables.

labs/08-HCP
  conceptos de HCP Terraform: organizaciones, workspaces, runs, policy checks y registry privado.

labs/lab-09-eks-repo-structure
  estructura Terraform multiambiente con módulos simulados para EKS.
```

## POC EKS

```text
poc-eks-platform/bootstrap/backend
  root module de bootstrap para crear un bucket S3 de state remoto.

poc-eks-platform/environments/sandbox
  ambiente principal; compone los módulos vpc, iam y eks.

poc-eks-platform/environments/shared
  plantilla heredada/reservada; no está lista para aplicar con los módulos actuales.

poc-eks-platform/modules/vpc
  VPC, subnets públicas/privadas, internet gateway, NAT gateway y route tables.

poc-eks-platform/modules/iam
  roles IAM para control plane y nodos EKS, más policy attachments.

poc-eks-platform/modules/eks
  cluster EKS, node group y access entries.

poc-eks-platform/modules/addons
  lista simulada de addons habilitados; no crea recursos AWS actualmente.

poc-eks-platform/modules/irsa
  módulo reservado; actualmente no contiene recursos.

poc-eks-platform/modules/s3-state-bucket
  bucket S3 con bloqueo público, versionado y cifrado AES256.

poc-eks-platform/modules/workloads
  módulo reservado para workloads; actualmente no contiene recursos.
```

## Conceptos clave a extraer

- Backend remoto vs provider.
- Root module vs child module.
- Resource vs data source.
- Variable vs local vs output.
- Inputs y outputs como contrato de módulo.
- Dependencias implícitas por referencia.
- `depends_on` para dependencias explícitas.
- `count` vs `for_each`.
- State local vs state remoto.
- Lock file de providers.
- HCP Terraform como plataforma de ejecución, gobierno y colaboración.

## Preguntas sugeridas

```text
Resume cómo cada lab se relaciona con el examen Terraform Associate 004.
```

```text
Explica la POC EKS por capas: bootstrap, environments y modules.
```

```text
Genera preguntas de práctica sobre state, modules, providers, variables y backends usando ejemplos de este repo.
```
