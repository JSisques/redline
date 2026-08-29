# Tasks — sumar-dos-numeros

Cada tarea sigue TDD: test primero (red), luego implementación mínima (green).

## Tarea 1 — `add` suma correctamente

- Test: casos positivos, negativos, decimales.
- Implementación: `export function add(a, b) { return a + b; }`.
- Estado: done.

## Tarea 2 — `parseNumber` valida input numérico

- Test: string numérico válido, string no numérico, string vacío.
- Implementación: `parseNumber` usando `Number()` + `Number.isFinite`, lanzando `InvalidNumberError`.
- Estado: done.

## Tarea 3 — CLI wiring

- Test: cubierto indirectamente por los tests de `add`/`parseNumber` (la capa de CLI en sí es un wrapper delgado, sin lógica propia que testear por separado en este MVP).
- Implementación: `src/cli.ts` — lee argv, valida, imprime resultado o error.
- Estado: done.

## Definición de "tarea completa"

Una tarea solo se considera completa si:
1. Existe un test que la cubre en `tests/`.
2. El test falló antes de la implementación (documentado en `progress/tester_sumar-dos-numeros.md`).
3. El test pasa después de la implementación (documentado en `progress/implementer_sumar-dos-numeros.md`).
