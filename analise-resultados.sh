#!/usr/bin/env bash
# Exemplo didático: resume linhas de um arquivo de log local.
# Não realiza varredura, autenticação ou tentativas de senha.
set -euo pipefail

if [[ $# -ne 1 || ! -f "$1" ]]; then
  echo "Uso: $0 arquivo_de_log.txt"
  exit 1
fi

echo "Total de linhas no arquivo:"
wc -l < "$1"

echo
echo "Linhas que contêm termos de falha (análise textual simples):"
grep -Ein 'failed|failure|invalid|denied|falha|inválid' "$1" || true
