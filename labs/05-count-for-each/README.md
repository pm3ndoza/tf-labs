# Lab 05 — count y for_each

Este lab practica creación condicional y repetición de recursos.

---

## Objetivo

Diferenciar:

```text
count = repetición por índice numérico
for_each = repetición por key/value
dynamic = repetición de bloques anidados
```

---

## Ejemplos

### count

```hcl
resource "local_file" "example" {
  count = var.enabled ? 1 : 0
}
```

### for_each

```hcl
resource "local_file" "example" {
  for_each = toset(["dev", "qa", "prod"])
}
```

---

## Regla de examen

```text
count usa count.index.
for_each usa each.key y each.value.
```

---

## No confundir

```text
dynamic block no crea recursos completos.
dynamic block crea bloques anidados dentro de un recurso.
```
