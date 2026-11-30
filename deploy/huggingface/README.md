---
title: Banco Sentry
emoji: 💰
colorFrom: green
colorTo: blue
sdk: docker
app_port: 7860
pinned: false
short_description: Gestão financeira (Quarkus + Angular + PostgreSQL)
---

# Banco Sentry

Sistema de gestão financeira (trabalho de faculdade). Código:

- API (Quarkus): https://github.com/glemanskipaim-design/finance-api
- Front (Angular): https://github.com/glemanskipaim-design/finance-ui

O `Dockerfile` baixa os dois repositórios, gera o front e empacota tudo no Quarkus.
O banco é um PostgreSQL no Supabase; a conexão e as chaves do JWT ficam nos *Secrets* do Space.
