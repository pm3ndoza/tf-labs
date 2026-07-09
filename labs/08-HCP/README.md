# Lab 08 - HCP Terraform

Este lab documenta conceptos de HCP Terraform para el examen Terraform Associate 004.

## Objetivo

Entender HCP Terraform como plataforma de colaboración, ejecución remota, governance y state remoto gestionado.

## Conceptos clave

```text
Organization
Project
Workspace
Remote execution
VCS-driven workflow
CLI-driven workflow
API-driven workflow
Speculative plans
Run history
Manual apply
Policy checks
Variable sets
Private registry
Drift detection
```

## Qué se practica en este directorio

Este lab es conceptual. No contiene configuración `.tf`; sirve como guía de estudio para diferenciar workflow local, ejecución remota y gobierno en HCP Terraform.

## Reglas de examen

```text
Project agrupa workspaces.
Workspace contiene state y runs.
Variable set comparte variables.
Policy checks bloquean apply según reglas.
Speculative plan revisa PR, no aplica.
Run history da auditoría.
Drift detection detecta cambios fuera de Terraform.
Private registry comparte módulos/providers.
```

## Trampas

```text
HCP Terraform no elimina state.
HCP Terraform no hace rollback automático.
Projects no fusionan state.
Variable sets no reemplazan policy checks.
Policy checks no son terraform validate.
```
