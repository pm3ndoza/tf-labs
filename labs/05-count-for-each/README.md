# Lab 05 - count y for_each

Este lab practica repetición de recursos con `count` y `for_each` usando archivos locales.

## Archivos del lab

```text
main.tf       recursos local_file con count y for_each
locals.tf     valores derivados
variables.tf  cantidad de archivos y descripciones por ambiente
outputs.tf    rutas o valores generados
versions.tf   versión de Terraform y providers
```

## Objetivo

Diferenciar:

```text
count    = repetición por índice numérico
for_each = repetición por clave/valor estable
dynamic  = repetición de bloques anidados dentro de un recurso
```

## Conceptos

- `count.index`.
- `each.key` y `each.value`.
- Diferencia entre lista, set y map al iterar.
- Estabilidad de direcciones en state.
- Recursos generados con provider `local`.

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

## Comandos

```bash
terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
terraform output
terraform destroy
```

## Regla de examen

```text
count usa count.index.
for_each usa each.key y each.value.
```

## No confundir

```text
Un dynamic block no crea recursos completos.
Un dynamic block crea bloques anidados dentro de un recurso existente.
```
