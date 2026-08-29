#!/usr/bin/env bash
# init.sh — la única fuente de verdad sobre si los tests pasan.
# No se fía de lo que diga ningún agente: instala dependencias reales y
# corre la suite de tests real, propagando su exit code.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

if ! command -v node >/dev/null 2>&1; then
  echo "error: node no está instalado" >&2
  exit 1
fi

if ! command -v npm >/dev/null 2>&1; then
  echo "error: npm no está instalado" >&2
  exit 1
fi

if [ ! -d node_modules ]; then
  echo "==> instalando dependencias"
  npm install
fi

echo "==> corriendo tests"
npm test
