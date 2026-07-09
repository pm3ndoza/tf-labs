# Lab 06 — State Management

Este lab practica cómo Terraform usa y manipula state.

---

## Objetivo

Entender que state no es solo un archivo: es el mapeo entre configuración y objetos reales.

---

## Conceptos

- `terraform.tfstate`.
- `terraform state list`.
- `terraform state show`.
- `terraform state rm`.
- `terraform import`.
- Plan JSON.
- Riesgo de editar state manualmente.
- Drift.

---

## Comandos

```bash
terraform state list
terraform state show <address>
terraform state rm <address>
terraform import <address> <id>
```

---

## Reglas de examen

```text
state list = lista direcciones
state show = muestra detalles de una dirección
state rm = Terraform olvida, pero no destruye
import = adopta recurso existente en state
```

---

## Seguridad

No editar `.tfstate` a mano salvo como último recurso y sabiendo el riesgo.

Para repo público, remover:

```text
terraform.tfstate
terraform.tfstate.backup
plan
tfplan.json
```
