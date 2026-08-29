# redline

Harness de ingeniería para trabajar con agentes de IA (Claude Code y OpenCode) bajo un flujo **SDD (Spec-Driven Development) + TDD estricto**, con orquestación **multiagente** (orchestrator, tester, implementer, reviewer) y todo el estado persistido en disco — no en el chat.

## Por qué

Un solo agente monolítico tiende a escribir código antes de tener claro el qué, y a "verificar" fiándose de su propio criterio en vez de correr los tests de verdad. Redline fuerza lo contrario:

1. Nunca se escribe código sin una spec previa.
2. El test se escribe antes que la implementación (TDD real: red → green).
3. El trabajo se reparte entre 4 roles con responsabilidades no solapadas.
4. Todo el estado vive en Markdown/JSON dentro del repo, para que sobreviva a reinicios de contexto.

## Estructura

```
AGENTS.md              # Punto de entrada: reglas, roles, flujo
feature_list.json       # Features y su estado (pending | in_progress | done)
docs/
  spec/<feature>/        # spec.md + design.md + tasks.md por feature
  conventions.md         # Estilo, naming, manejo de errores
  verification.md        # Qué significa "verificado" y qué comandos correr
progress/
  current.md             # Estado vivo de la sesión activa
  history.md              # Log append-only al cerrar cada feature
  <rol>_<feature>.md      # Resultado de cada rol por feature
init.sh                 # Verifica entorno + corre tests reales
.claude/agents/         # Roles como subagentes de Claude Code
.claude/settings.json   # Hook que bloquea marcar "done" sin tests en verde
.opencode/agent/        # Los mismos roles como agentes de OpenCode
```

Hay un ejemplo end-to-end completo ya generado: la feature `sumar-dos-numeros` (un CLI mínimo que suma dos números), con su spec en `docs/spec/sumar-dos-numeros/` y el rastro de los 4 roles en `progress/*_sumar-dos-numeros.md`. Úsala como referencia de formato antes de arrancar tu propia feature.

## Cómo abrir el repo

### Con Claude Code

```sh
claude
```

Dentro de la sesión, pide:

> implementa la siguiente feature pendiente

Claude Code leerá `AGENTS.md` y `feature_list.json`, verá que `sumar-dos-numeros` ya está `done` y que `restar-dos-numeros` está `pending`, y arrancará el flujo `propose → spec → design → tasks → apply → verify → archive` usando los subagentes de `.claude/agents/`. El hook en `.claude/settings.json` bloqueará cualquier intento de marcar la feature `done` si `./init.sh` no pasa o si no hay tests nuevos.

### Con OpenCode

```sh
opencode
```

Pide lo mismo:

> implementa la siguiente feature pendiente

OpenCode usará los agentes equivalentes en `.opencode/agent/` (mismo texto de reglas que en Claude Code, misma capa agnóstica de `AGENTS.md`/`docs/`/`progress/`). El bloqueo automático de "done sin tests" no está disponible de forma nativa en este MVP para OpenCode — el `reviewer` debe correr `./init.sh` manualmente antes de aprobar (ver `docs/verification.md`).

## Verificar el ejemplo

```sh
./init.sh
```

Instala dependencias si hace falta y corre la suite de tests del ejemplo (`tests/add.test.ts`). Debe salir con código 0.

## Alcance de este MVP

No incluye: memoria persistente tipo vector DB, soporte para herramientas más allá de Claude Code y OpenCode, niveles de riesgo en la revisión, ni instalador CLI — es una plantilla de repo para clonar/copiar manualmente. Ver `AGENTS.md` para el detalle completo de reglas y roles.
