# Design — sumar-dos-numeros

## Decisión

Dos módulos:

- `src/add.ts` — lógica pura, sin I/O:
  - `add(a: number, b: number): number` — suma directa, sin validación (la validación es responsabilidad del parseo de input, no de la operación matemática).
  - `parseNumber(label: string, raw: string): number` — convierte un string de argv en número, lanzando `InvalidNumberError` si no es un número finito (cubre `NaN`, `Infinity`, string vacío).
  - `InvalidNumberError` — clase de error tipada con mensaje que indica qué campo falló y qué valor recibió.

- `src/cli.ts` — capa de I/O:
  - Lee `process.argv.slice(2)` como `[rawA, rawB]`.
  - Si falta algún argumento, imprime uso y sale con código 1 antes de llamar a la lógica.
  - Llama a `parseNumber` para cada argumento; si lanza `InvalidNumberError`, imprime el mensaje a stderr y sale con código 1.
  - Si todo es válido, llama a `add` e imprime el resultado a stdout.

## Alternativas descartadas

- Validar dentro de `add`: descartado porque mezclaría validación de input (I/O) con lógica de negocio pura, dificultando testear `add` de forma aislada.
- Usar una librería de parseo de CLI (yargs/commander): descartado por ser un ejemplo mínimo — no aporta valor al MVP de Redline en sí.

## Interfaz pública

```ts
export function add(a: number, b: number): number;
export function parseNumber(label: string, raw: string): number;
export class InvalidNumberError extends Error {}
```
