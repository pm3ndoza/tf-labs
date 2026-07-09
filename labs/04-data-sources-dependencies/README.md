# Lab 04 — Data Sources y Dependencies

Este lab practica la diferencia entre leer infraestructura existente y gestionar infraestructura nueva.

---

## Objetivo

Entender:

```text
data = leer objeto existente
resource = gestionar lifecycle
```

---

## Conceptos

- Data sources.
- Resources.
- Referencias entre recursos.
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

---

## Regla de examen

```text
Referencia como aws_vpc.main.id crea dependencia implícita.
depends_on se usa si hay dependencia real sin referencia de atributos.
```
