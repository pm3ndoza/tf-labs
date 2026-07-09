# Lab 07 - Módulos

Este lab practica la relación entre un root module y un child module local. El root module llama al módulo ubicado en `modules/config_file` y le pasa valores explícitos.

## Objetivo

Entender root modules, child modules, inputs, outputs y alcance de variables.

## Estructura

```text
.
├── main.tf
├── variables.tf
├── outputs.tf
└── modules/
    └── config_file/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## Conceptos

- Root module.
- Child module.
- `module` block.
- `source`.
- Variables como inputs.
- Outputs como interfaz de salida.
- Reutilización.
- Alcance de variables.

## Comandos

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
terraform destroy
```

## Ejemplo conceptual

```hcl
module "config_file" {
  source = "./modules/config_file"

  filename = var.filename
  content  = var.content
}
```

## No confundir

```text
source = ubicación del código del módulo.
version = versión de un módulo del registry.
required_providers.version = versión del provider.
```
