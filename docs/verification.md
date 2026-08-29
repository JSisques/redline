# Verificación — Redline

Esto define, sin ambigüedad, qué significa que una feature está **verificada** y puede pasar a `done` en `feature_list.json`.

## Comando único de verdad

```sh
./init.sh
```

`init.sh` no se fía de lo que diga ningún agente: instala dependencias si hace falta y corre la suite de tests real. Exit code `0` = tests en verde. Cualquier otro código = no verificado, no se puede marcar `done`.

## Checklist de "verificado" para cerrar una feature

Todas las condiciones siguientes deben cumplirse:

1. **`./init.sh` sale con código 0.** No basta con que el agente diga "los tests pasan" — hay que ejecutarlo.
2. **Hay al menos un archivo de test nuevo o modificado para esta feature.** Si `tasks.md` describe N tareas, cada una debe tener un test correspondiente en `tests/`. Compruébalo contra el diff de la rama/commit de la feature.
3. **Los tests fueron escritos por el rol `tester` antes que la implementación** (red→green respetado) — esto se documenta en `progress/tester_<feature>.md` (qué tests, y que al escribirlos fallaban) y `progress/implementer_<feature>.md` (qué cambió para que pasaran).
4. **El código cumple `docs/conventions.md`.** Revisión manual/automática del `reviewer`.
5. **El resultado cumple lo descrito en `docs/spec/<feature>/spec.md`.** El `reviewer` compara explícitamente contra el intent/scope original, no solo contra los tests.

Si cualquiera de estos puntos falla, el `reviewer` rechaza con el motivo concreto (cuál punto, por qué) en `progress/reviewer_<feature>.md`, y la feature vuelve a `in_progress`.

## Cómo se aplica automáticamente (Claude Code)

`.claude/settings.json` registra un hook que corre `scripts/check-tests-before-done.sh` (que a su vez llama a `init.sh` y comprueba el punto 2 vía `git diff`) antes de permitir que se edite `feature_list.json` marcando una feature como `done`. Si el check falla, la edición se bloquea. Ver ese archivo para el detalle técnico.

## Cómo se aplica en OpenCode

Mismo criterio de esta página. OpenCode no tiene hoy un hook nativo equivalente a `PreToolUse` de Claude Code para este MVP — el `reviewer` es responsable de correr manualmente `./init.sh` y `scripts/check-tests-before-done.sh` antes de aprobar el cierre. Queda documentado como limitación conocida del adaptador de OpenCode en este MVP.
