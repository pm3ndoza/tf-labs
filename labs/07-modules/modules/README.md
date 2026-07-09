# Módulo config_file

Módulo simple para practicar inputs, outputs y encapsulación.

## Objetivo

Demostrar cómo un child module recibe valores desde el root module, crea recursos y devuelve outputs.

## Archivos

```text
main.tf
variables.tf
outputs.tf
```

## Conceptos

- Variables del child module.
- Outputs del child module.
- Resource encapsulado.
- Reutilización.
- Separación entre implementación e interfaz.

## Uso desde el root module

```hcl
module "config_file" {
  source = "./modules/config_file"

  project_name  = var.project_name
  environment   = var.environment
  content_lines = ["linea 1", "linea 2"]
  tags          = {}
}
```

## Regla de examen

```text
El child module no hereda automáticamente variables del root.
El root debe pasarlas explícitamente en el module block.
```
