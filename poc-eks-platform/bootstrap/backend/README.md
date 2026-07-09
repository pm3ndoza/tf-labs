# Bootstrap del backend

Root module para crear el bucket S3 que se usa como backend remoto de Terraform.

## Archivos

```text
main.tf          llama al módulo s3-state-bucket
providers.tf     configuración del provider AWS
variables.tf     inputs de bootstrap
terraform.tfvars valores concretos del bucket
outputs.tf       nombre y ARN del bucket
versions.tf      versión de Terraform/providers
```

## Qué crea

Usa el módulo `../../modules/s3-state-bucket` para crear:

- Bucket S3.
- Bloqueo de acceso público.
- Versionado.
- Cifrado AES256.

## Flujo

```bash
terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
terraform output
```

## Relación con los ambientes

Después de crear este bucket, los ambientes pueden usarlo en su `backend.tf`.

No ejecutes `terraform destroy` sin revisar si algún ambiente depende de ese state remoto.
