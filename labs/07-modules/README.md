# Lab 07 - Modules

## Goal

Understand root modules, child modules, module inputs, module outputs, and variable scope. and Entender la diferencia entre root module y child module.

---

## Estructura

```text
.
├── main.tf
├── variables.tf
├── outputs.tf
└── modules/
    └── config_file/
```

---

## Conceptos

- Root module.
- Child module.
- `module` block.
- `source`.
- Variables como inputs.
- Outputs como interfaz de salida.
- Reutilización.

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
Concepts
root module
child module
module source
module inputs
module outputs
variable scope
```
---

# Paso 8 — Probar


```bash
cd labs/07-modules


terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

---

## Ejemplo conceptual

```hcl
module "config_file" {
  source = "./modules/config_file"

  filename = var.filename
  content  = var.content
}
```

---

## No confundir

```text
source = dónde está el código del módulo.
version = versión del módulo registry.
required_providers.version = versión del provider.
```
