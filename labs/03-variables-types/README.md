# Lab 03 - Variables, tipos y validaciones

Este lab practica variables de Terraform, tipos complejos, validaciones, locals y uso de `terraform.tfvars`.

## Archivos del lab

```text
variables.tf       declaraciones, tipos y validaciones
terraform.tfvars   valores de entrada para el lab
locals.tf          valores derivados
main.tf            recursos/ejemplos que consumen variables
outputs.tf         salidas para inspeccionar resultados
versions.tf        versión de Terraform y providers
```

## Objetivo

Entender cómo Terraform recibe datos, valida restricciones y transforma valores antes de usarlos en recursos u outputs.

## Tipos importantes

```text
string
number
bool
list(string)
set(string)
map(string)
object({...})
tuple([...])
```

## Conceptos

- Variables obligatorias y variables con `default`.
- Validaciones con `validation`.
- Tipos primitivos y tipos complejos.
- `terraform.tfvars`.
- `locals`.
- `jsonencode`.
- Outputs para inspeccionar valores finales.

## Reglas rápidas

```text
object = atributos nombrados; cada atributo define su tipo.
tuple  = posiciones fijas; cada posición define su tipo.
map    = claves dinámicas; valores del mismo tipo.
set    = valores únicos sin orden garantizado.
list   = valores ordenados.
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
