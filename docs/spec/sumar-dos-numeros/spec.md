# Spec — sumar-dos-numeros

## Intent

Ofrecer un CLI mínimo que sume dos números, como ejemplo de referencia del flujo SDD+TDD de Redline. No resuelve un problema de negocio real; existe para que cualquier agente (o persona) vea el flujo completo `propose → spec → design → tasks → apply → verify → archive` aplicado a algo trivial y verificable.

## Scope

Incluye:
- Una función pura `add(a: number, b: number): number`.
- Un parseo de input desde argumentos de CLI que valida que sean números finitos, con error explícito si no lo son.
- Un entrypoint de CLI (`src/cli.ts`) que usa ambas y imprime el resultado por stdout, o el error por stderr con exit code 1.

No incluye:
- Soporte para más de dos números o para operaciones distintas a la suma.
- Parseo de flags (`--help`, etc.) ni interfaz interactiva.
- Persistencia ni configuración.

## Approach

Separar lógica de negocio (`add`, `parseNumber`) de la capa de I/O (`cli.ts`), siguiendo `docs/conventions.md`: la lógica lanza errores tipados (`InvalidNumberError`), la capa de CLI los captura y traduce a exit code + mensaje de usuario.

## Criterio de aceptación

- `node dist/cli.js 2 3` imprime `5`.
- `node dist/cli.js 2 abc` imprime un error a stderr y sale con código 1.
- `add`, `parseNumber` y el comportamiento del CLI están cubiertos por tests (ver `docs/spec/sumar-dos-numeros/tasks.md`).
