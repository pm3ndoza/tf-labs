# Lab 04 - Data sources y dependencias

Este lab practica la diferencia entre leer información existente y gestionar objetos nuevos con Terraform.

## Archivos del lab

```text
main.tf       data sources, resources y referencias
locals.tf     valores derivados para el lab
variables.tf  entradas configurables
outputs.tf    valores para inspeccionar dependencias
versions.tf   versión de Terraform y providers
```

## Objetivo

Entender:

```text
data = leer objeto existente
resource = gestionar lifecycle
```

## Conceptos

- Data sources.
- Resources.
- Referencias entre objetos.
- Dependencias implícitas.
- `depends_on` para dependencias explícitas.
- Outputs.

---

## Ejemplo conceptual

```hcl
data "aws_vpc" "shared" {
  id = "vpc-xxxx"
}

resource "aws_subnet" "app" {
  vpc_id = data.aws_vpc.shared.id
}
```

Interpretación:

```text
Lee una VPC existente.
Gestiona una subnet nueva.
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
Una referencia como aws_vpc.main.id crea una dependencia implícita.
depends_on se usa cuando existe una dependencia real que no aparece como referencia de atributos.
```
