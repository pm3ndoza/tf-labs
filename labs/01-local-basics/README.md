# Lab 01 - Fundamentos locales

Primer laboratorio para practicar el flujo mínimo de Terraform usando providers locales. No crea infraestructura cloud; genera un nombre aleatorio y un archivo dentro del directorio del lab.

## Archivos del lab

```text
main.tf       recursos random_pet y local_file
locals.tf     nombre y contenido del archivo
variables.tf  variables de entrada
outputs.tf    valores expuestos al final del apply
version.tf    versión de Terraform y providers requeridos
```

## Objetivo

Entender la secuencia base:

```text
escribir configuración -> init -> plan -> apply -> revisar outputs
```

## Conceptos

- Working directory.
- Root module.
- Providers `random` y `local`.
- Recursos `random_pet` y `local_file`.
- State local.
- Outputs.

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
terraform init descarga providers y prepara el directorio.
terraform plan muestra los cambios propuestos.
terraform apply ejecuta los cambios y actualiza el state.
terraform destroy elimina los recursos gestionados por Terraform.
```
