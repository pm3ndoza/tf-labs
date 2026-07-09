# Lab 02 — Providers y Versions

Este lab practica cómo Terraform declara e instala providers.

---

## Objetivo

Entender la diferencia entre:

```text
required_providers = qué provider/plugin necesito
provider block = cómo configuro ese provider
```

---

## Commands

```bash
terraform init
terraform providers
terraform version
terraform fmt
terraform validate
terraform plan
terraform apply
terraform init -upgrade
terraform destroy
```

---

## Archivos relevantes

```text
versions.tf
main.tf
outputs.tf
provider-notes.txt
```

---

## Conceptos

- `terraform.required_providers`.
- Version constraints.
- Provider source.
- Provider configuration.
- `.terraform.lock.hcl`.
- Outputs.
- Locals.

---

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

---

## Regla de examen

```text
required_providers instala/limita plugins.
provider block configura cómo usar la API.
```

---

## No confundir

```text
module version != provider version
backend != provider
workspace != provider
```
