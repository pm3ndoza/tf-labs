# Module — config_file

Módulo simple para practicar inputs, outputs y encapsulación.

---

## Objetivo

Demostrar cómo un child module recibe valores del root module y devuelve outputs.

---

## Archivos

```text
main.tf
variables.tf
outputs.tf
```

---

## Conceptos

- Variables del child module.
- Outputs del child module.
- Resource encapsulado.
- Reutilización.
- Separación entre implementación e interfaz.

---

## Regla de examen

```text
El child module no hereda automáticamente variables del root.
El root debe pasarlas explícitamente en el module block.
```

Ejemplo:

```hcl
module "config_file" {
  source = "./modules/config_file"

  filename = var.filename
}
```
