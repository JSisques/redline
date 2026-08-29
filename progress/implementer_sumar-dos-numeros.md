# implementer — sumar-dos-numeros

## Implementación

- `src/add.ts`: `add(a, b)`, `parseNumber(label, raw)`, `InvalidNumberError`. Mínimo necesario para satisfacer `tests/add.test.ts` — sin validación extra ni casos no cubiertos por los tests del `tester`.
- `src/cli.ts`: wrapper de I/O sobre `add`/`parseNumber`, según `docs/spec/sumar-dos-numeros/design.md`.

## Estado después de implementar (green)

`npm test` → 6/6 tests pasan (`tests/add.test.ts`), sin modificar ningún test existente.

## Entregado a

`reviewer`.

## Fuera de alcance de este rol

No se añadió ni modificó ningún archivo bajo `tests/`.
