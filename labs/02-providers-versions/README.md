# Lab 02 - Providers y versiones

Este lab practica cómo Terraform declara, instala y bloquea versiones de providers.

## Archivos del lab

```text
versions.tf          required_version y required_providers
main.tf              recursos usados para probar providers
outputs.tf           valores generados por el lab
provider-notes.txt   notas de apoyo
.terraform.lock.hcl  lock file generado por terraform init
```

## Objetivo

Distinguir dos responsabilidades:

```text
required_providers = qué plugin necesita Terraform y qué versión acepta
provider block     = cómo se configura el provider para usar una API
```

## Conceptos

- `terraform.required_providers`.
- Source del provider, por ejemplo `hashicorp/local`.
- Constraints de versión.
- `.terraform.lock.hcl`.
- Instalación y actualización de providers.
- Outputs y locals de apoyo.

## Comandos

```bash
terraform fmt
terraform init
terraform providers
terraform version
terraform validate
terraform plan
terraform apply
terraform init -upgrade
terraform destroy
```

## Ejemplo conceptual

```hcl
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}
```

## Regla de examen

```text
required_providers declara e instala plugins.
El provider block configura cómo Terraform usa esos plugins.
El lock file fija selecciones concretas para ejecuciones reproducibles.
```

## No confundir

```text
Versión de módulo != versión de provider.
Backend != provider.
Workspace != provider.
```
