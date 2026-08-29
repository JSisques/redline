# Estado vivo de la sesión activa

> Este archivo lo mantiene el `orchestrator`. Se sobrescribe en cada sesión con el estado real — no es un log histórico (eso es `progress/history.md`).

## Feature activa

Ninguna. La feature de ejemplo (`sumar-dos-numeros`) está `done`. La siguiente feature `pending` en `feature_list.json` es `restar-dos-numeros`.

## Última acción

MVP de Redline inicializado con la feature de ejemplo completa end-to-end.

## Próximo paso sugerido

Pedir al agente: "implementa la siguiente feature pendiente" para arrancar `restar-dos-numeros` desde `propose`.
