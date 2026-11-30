#!/usr/bin/env bash
# Roda uma vez, quando o Codespace é criado: baixa o front e as dependências dos dois projetos.
set -e
cd "$(dirname "$0")/.."    # pasta do finance-api

UI=../finance-ui
if [ ! -d "$UI" ]; then
  git clone https://github.com/glemanskipaim-design/finance-ui.git "$UI"
fi
(cd "$UI" && npm ci)

# Baixa as dependências do Maven agora, para a API subir mais rápido depois.
bash mvnw -B -q -DskipTests package
