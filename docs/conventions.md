# Convenciones — Redline

Aplican a todo el código en `src/` y `tests/`, sea del lenguaje/stack que sea usado en cada feature.

## Estilo (ejemplo de referencia: TypeScript)

- Naming: `camelCase` para funciones y variables, `PascalCase` para tipos/clases, kebab-case para nombres de archivo (`add.ts`, `add.test.ts`).
- Prohibido `any`. Si el tipo es genuinamente desconocido, usa `unknown` y estrecha el tipo explícitamente.
- Sin exports por defecto (`export default`); usa exports nombrados para que los imports sean explícitos.
- Funciones puras siempre que sea posible. La lógica de negocio (`src/add.ts`) va separada de la capa de I/O (`src/cli.ts`).

## Manejo de errores

- Nunca falles en silencio. Un input inválido debe lanzar un error explícito o devolver un resultado de error explícito — nunca `NaN`, `undefined` silencioso, o un valor por defecto inventado.
- Los mensajes de error deben decir qué se esperaba y qué se recibió.
- La capa de CLI (`src/cli.ts`) es responsable de capturar errores de la capa de lógica y traducirlos a un mensaje de usuario + exit code distinto de 0. La capa de lógica (`src/add.ts`) lanza errores tipados, no hace `process.exit`.

## Estructura de carpetas

- `src/` — código de producción. Un archivo por responsabilidad.
- `tests/` — un archivo de test por archivo de `src/`, mismo nombre + `.test.ts`.
- No mezclar tests dentro de `src/`.

## Tests

- Un test por comportamiento, no por función. Nombra los tests describiendo el comportamiento esperado ("suma dos negativos", no "test 3").
- Cubre al menos: caso feliz, caso límite, caso de error.
- Los tests son la especificación ejecutable de la tarea — si una tarea de `tasks.md` no tiene un test que la cubra, no está completa.

## Commits (cuando aplique)

- Un commit por transición de fase del flujo SDD cuando tenga sentido (p.ej. "spec: sumar-dos-numeros", "test(red): add.test.ts", "feat(green): implement add"), para que el historial de git narre el mismo flujo que `progress/history.md`.
