# Módulo s3-state-bucket

Child module para crear un bucket S3 usado como backend remoto de Terraform.

## Archivos

```text
main.tf       bucket, bloqueo público, versionado y cifrado
variables.tf  bucket_name y force_destroy
outputs.tf    nombre y ARN del bucket
versions.tf   versión de Terraform/providers
```

## Recursos principales

- `aws_s3_bucket.this`
- `aws_s3_bucket_public_access_block.this`
- `aws_s3_bucket_versioning.this`
- `aws_s3_bucket_server_side_encryption_configuration.this`

## Características

- Bloquea acceso público.
- Habilita versionado.
- Usa cifrado SSE-S3 con `AES256`.
- Permite controlar `force_destroy` por variable.

## Outputs

- `bucket_name`
- `bucket_arn`

## Relación con bootstrap

El root module `bootstrap/backend` usa este módulo para crear el bucket antes de configurar backend remoto en los ambientes.
