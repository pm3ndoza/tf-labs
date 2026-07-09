# Módulo irsa

Módulo reservado para implementar IAM Roles for Service Accounts.

## Estado actual

Actualmente no contiene recursos en `main.tf`. Está presente para mantener la estructura de la POC y dejar preparado el punto de extensión.

## Uso futuro

Este módulo podría encargarse de:

- Crear IAM policies para service accounts.
- Crear roles con trust policy contra el OIDC provider del cluster.
- Exponer ARNs de roles para workloads o addons.

## Regla de diseño

```text
IRSA debe vivir separado de IAM base porque depende del cluster/OIDC y de workloads concretos.
```
