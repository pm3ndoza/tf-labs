# NotebookLM Index

Este archivo resume cómo NotebookLM debe interpretar el repositorio.

---

## Propósito del repo

Este repo combina labs de Terraform Associate 004 con una POC reusable de EKS Platform.

---

## Labs

```text
labs/01-Lab Inicial
  workflow básico

labs/02-providers-versions
  providers, versions, locals, outputs

labs/03-variables-types
  variables y type constraints

labs/04-data-sources-dependencies
  data sources, resources, dependencies

labs/05-count-for-each
  count, for_each, dynamic

labs/06-state-management
  state commands, import, state rm, plan json

labs/07-modules
  root modules, child modules, module interface

labs/08-HCP
  HCP Terraform concepts

labs/lab-09-eks-repo-structure
  estructura reusable multiambiente
```

---

## POC

```text
poc-eks-platform/bootstrap/backend
  crea backend remoto

poc-eks-platform/environments/sandbox
  ambiente principal

poc-eks-platform/environments/shared
  recursos compartidos

poc-eks-platform/modules
  módulos reutilizables
```

---

## Conceptos clave a extraer

- Backend vs provider.
- Resource vs data.
- Variable vs local vs output.
- Root module vs child module.
- State management.
- for_each vs count vs dynamic.
- Provider alias.
- HCP Terraform governance.
- Modules as reusable building blocks.
