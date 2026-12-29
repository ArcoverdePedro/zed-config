#!/usr/bin/env bash
# Aplica settings.json e keymap.json no Zed (Linux), com backup dos atuais.
set -euo pipefail

origem="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
destino="${XDG_CONFIG_HOME:-$HOME/.config}/zed"
data="$(date +%Y%m%d-%H%M%S)"

mkdir -p "$destino"

for arquivo in settings.json keymap.json; do
  if cmp -s "$origem/$arquivo" "$destino/$arquivo"; then
    echo "$arquivo: já está igual"
    continue
  fi
  if [ -e "$destino/$arquivo" ]; then
    cp -p "$destino/$arquivo" "$destino/$arquivo.bak-$data"
    echo "$arquivo: backup em $destino/$arquivo.bak-$data"
  fi
  cp "$origem/$arquivo" "$destino/$arquivo"
  echo "$arquivo: aplicado"
done

command -v zed >/dev/null || echo "Aviso: Zed não encontrado. Instale em https://zed.dev/download"
command -v shellcheck >/dev/null || echo "Aviso: instale o shellcheck para ver avisos em scripts Bash"

echo "Pronto. Reinicie o Zed para instalar as extensões."
