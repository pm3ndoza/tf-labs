# Ambiente shared

Directorio reservado para recursos compartidos entre ambientes.

## Estado actual

No contiene configuración Terraform. Está presente para mostrar dónde ubicar recursos comunes como:

- DNS compartido.
- Buckets comunes.
- Repositorios ECR.
- Redes compartidas.
- Roles o políticas globales.

## Regla de diseño

```text
Usar shared solo para recursos realmente compartidos.
Evitar mezclar recursos específicos de dev, qa o prod.
```
