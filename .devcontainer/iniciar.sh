#!/usr/bin/env bash
# Roda toda vez que o Codespace liga: banco, API e front em segundo plano.
# Acompanhar: tail -f /tmp/api.log   ou   tail -f /tmp/front.log
cd "$(dirname "$0")/.."    # pasta do finance-api

# O Docker do Codespace leva alguns segundos para ficar pronto.
until docker info > /dev/null 2>&1; do sleep 1; done
docker compose up -d                       # PostgreSQL (cria as tabelas na primeira vez)

setsid nohup bash mvnw quarkus:dev -Dquarkus.console.enabled=false > /tmp/api.log 2>&1 &

cd ../finance-ui
# --host e --allowed-hosts: aceitar o endereço *.app.github.dev que o Codespaces cria.
setsid nohup npx ng serve --host 0.0.0.0 --allowed-hosts > /tmp/front.log 2>&1 &

echo "Subindo... em 1 a 2 minutos o Banco Sentry abre na aba Ports (porta 4200)."
