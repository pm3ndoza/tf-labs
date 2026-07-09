# Lab 06 - Gestión de state

Este lab practica cómo Terraform usa y manipula state.

## Archivos del lab

```text
main.tf       recursos usados para practicar state
variables.tf  entradas del lab
outputs.tf    salidas del lab
versions.tf   versión de Terraform y providers
tfplan.json   ejemplo de plan en JSON
```

## Objetivo

Entender que el state no es solo un archivo: es el mapeo entre la configuración de Terraform y los objetos reales.

## Conceptos

- `terraform.tfstate`.
- `terraform state list`.
- `terraform state show`.
- `terraform state rm`.
- `terraform import`.
- Plan JSON.
- Riesgo de editar state manualmente.
- Drift.

## Comandos

```bash
terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
terraform state list
terraform state show <address>
terraform state rm <address>
terraform import <address> <id>
terraform show -json plan > tfplan.json
```

## Reglas de examen

```text
state list = lista direcciones gestionadas.
state show = muestra detalles de una dirección.
state rm   = Terraform olvida el objeto, pero no lo destruye.
import     = adopta un recurso existente dentro del state.
```

## Seguridad

No editar `.tfstate` a mano salvo como último recurso y sabiendo el riesgo.

Para repo público, remover:

```text
terraform.tfstate
terraform.tfstate.backup
plan
tfplan.json
```
