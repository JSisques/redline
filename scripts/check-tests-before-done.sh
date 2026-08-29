#!/usr/bin/env bash
# Hook de Claude Code (PreToolUse, Edit|Write).
# Se dispara en cada intento de Edit/Write. Si el archivo tocado es
# feature_list.json y el nuevo contenido marca alguna feature como "done",
# bloquea la operación a menos que:
#   1. ./init.sh pase (exit 0), y
#   2. haya tests nuevos o modificados en tests/ respecto a HEAD.
#
# Exit code 2 = bloquea la tool call y devuelve stderr a Claude como motivo.
# Exit code 0 = permite la tool call.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

INPUT="$(cat)"

read_field() {
  # $1 = expresión de acceso al campo dentro de tool_input, p.ej. "file_path"
  node -e '
    let raw = "";
    process.stdin.on("data", d => raw += d);
    process.stdin.on("end", () => {
      try {
        const data = JSON.parse(raw);
        const ti = data.tool_input || {};
        const val = ti["'"$1"'"];
        process.stdout.write(typeof val === "string" ? val : "");
      } catch {
        process.stdout.write("");
      }
    });
  ' <<< "$INPUT"
}

FILE_PATH="$(read_field file_path)"

# Solo nos importan ediciones a feature_list.json.
if [[ "$FILE_PATH" != *feature_list.json ]]; then
  exit 0
fi

NEW_CONTENT="$(node -e '
  let raw = "";
  process.stdin.on("data", d => raw += d);
  process.stdin.on("end", () => {
    try {
      const data = JSON.parse(raw);
      const ti = data.tool_input || {};
      process.stdout.write(ti.content ?? ti.new_string ?? "");
    } catch {
      process.stdout.write("");
    }
  });
' <<< "$INPUT")"

# Si la edición no menciona "done", no es un intento de cerrar una feature.
if [[ "$NEW_CONTENT" != *'"done"'* ]]; then
  exit 0
fi

echo "check-tests-before-done: edición de feature_list.json hacia 'done' detectada — verificando..." >&2

if ! ./init.sh >&2; then
  echo "BLOQUEADO: ./init.sh no pasa. No se puede marcar la feature como done hasta que los tests reales pasen." >&2
  exit 2
fi

if git rev-parse --git-dir >/dev/null 2>&1 && git rev-parse HEAD >/dev/null 2>&1; then
  CHANGED_TESTS="$(git diff --name-only HEAD -- tests/ 2>/dev/null || true)"
  UNTRACKED_TESTS="$(git status --porcelain -- tests/ 2>/dev/null || true)"
  if [[ -z "$CHANGED_TESTS" && -z "$UNTRACKED_TESTS" ]]; then
    echo "BLOQUEADO: no hay tests nuevos ni modificados en tests/ respecto a HEAD. Una feature no puede cerrarse sin tests propios." >&2
    exit 2
  fi
else
  echo "aviso: no hay historial git todavía — no se puede comprobar el diff de tests/, solo se valida ./init.sh." >&2
fi

echo "check-tests-before-done: verificación OK, se permite la edición." >&2
exit 0
