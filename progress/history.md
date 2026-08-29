# Historial (append-only)

Cada entrada se añade al cerrar una feature (`archive`). No se edita ni se borra nada de aquí, solo se añade al final.

---

## 2026-08-29 — sumar-dos-numeros — done

- **propose**: CLI mínimo que suma dos números, como ejemplo de referencia del flujo SDD+TDD.
- **spec/design/tasks**: `docs/spec/sumar-dos-numeros/`.
- **apply**: tester escribió `tests/add.test.ts` (rojo: `add`, `parseNumber`, `InvalidNumberError` no existían) → implementer creó `src/add.ts` y `src/cli.ts` (verde: 6/6 tests pasan).
- **verify**: reviewer corrió `./init.sh` (exit 0, 6 tests pasan) y comparó contra `docs/spec/sumar-dos-numeros/spec.md` → aprobado.
- **archive**: `feature_list.json` → `status: done`.
- Referencias: `progress/orchestrator_sumar-dos-numeros.md`, `progress/tester_sumar-dos-numeros.md`, `progress/implementer_sumar-dos-numeros.md`, `progress/reviewer_sumar-dos-numeros.md`.
