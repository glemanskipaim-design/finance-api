# Banco Sentry no Codespaces

O Codespace já sobe tudo sozinho: banco PostgreSQL, API (Quarkus) e front (Angular).

1. Espere 1 a 2 minutos depois que o Codespace abrir.
2. Abra a aba **Ports** (painel de baixo) e clique no globo da porta **4200 – Banco Sentry**.
3. Clique em **Não tenho conta, quero me cadastrar**, crie um usuário e use o sistema.

O front fica em `../finance-ui` (pasta ao lado, baixada do repositório finance-ui).

Se algo não abrir, veja os logs no terminal:

```bash
tail -f /tmp/api.log     # API
tail -f /tmp/front.log   # front
```

Para subir de novo: `bash .devcontainer/iniciar.sh`.
