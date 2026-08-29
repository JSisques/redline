# AGENTS.md — Redline

Este archivo es el punto de entrada para cualquier agente (Claude Code, OpenCode, o cualquier otro) que trabaje en este repo. Léelo primero, siempre.

## Reglas de oro

1. **Nunca escribas código de producción sin una spec previa.** Toda feature vive en `docs/spec/<feature>/` (spec.md + design.md + tasks.md) antes de que se toque una línea en `src/`.
2. **TDD real: red antes que green.** Los tests para la tarea actual se escriben primero, se corren y deben fallar, y solo entonces se implementa el mínimo código para hacerlos pasar.
3. **Los roles no se solapan.** Cada rol tiene una responsabilidad y un límite estrictos (ver abajo). Un agente actuando como `implementer` no escribe tests nuevos ni los modifica; uno actuando como `orchestrator` no toca código de producción.
4. **Todo el estado vive en disco, no en el chat.** `feature_list.json`, `progress/`, y `docs/spec/` son la fuente de verdad. Si el contexto se reinicia, el siguiente agente debe poder reconstruir dónde estaba todo leyendo estos archivos, no el historial de chat.
5. **Solo una feature `in_progress` a la vez.** Antes de empezar una nueva, comprueba `feature_list.json`.
6. **Nada se marca `done` sin que los tests reales pasen.** `init.sh` es la única fuente de verdad sobre si algo pasa o no — nunca te fíes de que un agente diga "ya pasa".

## Roles

| Rol | Hace | No hace | Escribe en |
|---|---|---|---|
| **orchestrator** | Lee `feature_list.json` + la spec, arma el plan, invoca a `tester` y luego a `implementer`, y al final a `reviewer` | Nunca escribe código de producción ni tests | `progress/orchestrator_<feature>.md` |
| **tester** | Dada `docs/spec/<feature>/tasks.md`, escribe primero los tests que fallan (red) para la tarea actual | No implementa la solución | `progress/tester_<feature>.md` |
| **implementer** | Implementa el mínimo código para que los tests del `tester` pasen (green) | No añade tests nuevos ni toca tests existentes | `progress/implementer_<feature>.md` |
| **reviewer** | Valida el resultado contra `docs/conventions.md`, `docs/verification.md` y la spec original; aprueba o rechaza con motivo | No edita código | `progress/reviewer_<feature>.md` |

Cada rol solo devuelve al orchestrator (o al chat) una referencia corta a su archivo en `progress/` — nunca código completo pegado en el chat.

## Flujo SDD

```
propose → spec → design → tasks → apply (TDD: red→green) → verify → archive
```

- **propose**: el orchestrator resume intent/scope/approach de la feature y pide confirmación antes de seguir.
- **spec + design + tasks**: se escriben en `docs/spec/<feature>/`.
- **apply**: tester escribe tests (red) → implementer los hace pasar (green). No se puede marcar la feature `done` si no hay tests nuevos/modificados para esa feature, o si no pasan — esto se aplica con un hook, ver `.claude/settings.json`.
- **verify**: reviewer corre `init.sh` y compara el resultado contra la spec.
- **archive**: la feature pasa a `done` en `feature_list.json` y se anota en `progress/history.md`.

## Dónde está cada cosa (divulgación progresiva)

- **Reglas de estilo y convenciones de código** → `docs/conventions.md`
- **Qué significa "verificado" y qué comandos correr** → `docs/verification.md`
- **Specs de cada feature** → `docs/spec/<feature>/{spec,design,tasks}.md`
- **Lista de features y su estado** → `feature_list.json`
- **Estado vivo de la sesión activa** → `progress/current.md`
- **Log histórico de features cerradas** → `progress/history.md`
- **Salida de cada rol por feature** → `progress/<rol>_<feature>.md`
- **Ejemplo end-to-end de referencia** → feature `sumar-dos-numeros` (ver `docs/spec/sumar-dos-numeros/` y `progress/*_sumar-dos-numeros.md`)

## Cómo empezar

1. Lee `feature_list.json`. Si hay una feature `in_progress`, retómala. Si no, coge la primera `pending`.
2. Lee `docs/spec/<feature>/` si ya existe; si no, arranca en `propose`.
3. Sigue el flujo SDD de arriba, respetando los límites de cada rol.
4. Antes de marcar `done`, asegúrate de que `./init.sh` pasa.
