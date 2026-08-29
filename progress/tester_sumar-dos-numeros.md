# tester — sumar-dos-numeros

## Tests escritos

Archivo: `tests/add.test.ts`

- `add`: suma dos positivos, dos negativos, decimales.
- `parseNumber`: parsea un número válido, lanza `InvalidNumberError` con string no numérico, lanza `InvalidNumberError` con string vacío.

## Estado antes de implementar (red)

Al escribir estos tests, `src/add.ts` no existía todavía. Correr `npm test` en ese punto falla con `Cannot find module '../src/add.js'` — los 6 tests fallan por ausencia del módulo, confirmando el estado rojo esperado antes de que `implementer` actúe.

## Entregado a

`implementer`, vía referencia a `tests/add.test.ts` y `docs/spec/sumar-dos-numeros/tasks.md`.

## Fuera de alcance de este rol

No se tocó `src/`. No se implementó ninguna solución.
