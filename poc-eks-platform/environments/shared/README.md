# Ambiente shared

Directorio reservado para recursos compartidos entre ambientes.

## Estado actual

Contiene una plantilla heredada que compone módulos `vpc`, `iam`, `eks` y `addons`, pero no está alineada con los módulos reales actuales de `poc-eks-platform`.

No se recomienda ejecutar `terraform plan` o `terraform apply` en este directorio sin ajustar primero:

- variables requeridas por `modules/vpc`.
- variables requeridas por `modules/eks`.
- validaciones de `environment` en módulos que actualmente aceptan `sandbox`.
- backend remoto.

## Uso esperado

Este ambiente debería usarse para recursos realmente compartidos, por ejemplo:

- DNS.
- Buckets comunes.
- Repositorios ECR.
- Redes compartidas.
- Roles o políticas globales.

## Regla de diseño

```text
shared no debe mezclar recursos propios de sandbox, dev, qa o prod.
```
