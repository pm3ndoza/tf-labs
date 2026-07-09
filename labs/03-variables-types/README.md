# Lab 03 - Variables, Types and Validation

## Goal

Practice Terraform variables, complex types, validations, locals, and tfvars.

---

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

---

## Commands

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
terraform destroy
```

---

## Reglas rápidas

```text
object = atributos nombrados, tipos pueden variar
tuple = posiciones fijas, tipos pueden variar
map = keys dinámicas, valores del mismo tipo
set = valores únicos, sin orden
list = valores ordenados
```

---

## Concepts

string
number
bool
list
map
object
validation
locals
terraform.tfvars
jsonencode

---

## 9. Ejecutar el workflow

Corré:

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```
