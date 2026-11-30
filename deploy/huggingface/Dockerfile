# Banco Sentry online: front (Angular) + API (Quarkus) num container só, no Hugging Face Spaces.
# Este arquivo fica no repositório do Space; ele baixa o código dos dois repositórios do GitHub.
# Configurações sensíveis (banco, chaves do JWT) vêm dos "Secrets" do Space, nunca daqui.

# 1) Front: gera os arquivos estáticos do Angular
FROM node:24-alpine AS front
RUN apk add --no-cache git
ARG REPO_UI=https://github.com/glemanskipaim-design/finance-ui.git
RUN git clone --depth 1 "$REPO_UI" /ui
WORKDIR /ui
RUN npm ci && npx ng build

# 2) API: o Quarkus empacota o front junto (META-INF/resources é servido como site estático)
FROM maven:3.9-eclipse-temurin-17 AS api
ARG REPO_API=https://github.com/glemanskipaim-design/finance-api.git
RUN git clone --depth 1 "$REPO_API" /api
WORKDIR /api
COPY --from=front /ui/dist/finance-ui/browser/ src/main/resources/META-INF/resources/
# Os testes precisam de um PostgreSQL local; eles rodam no PC antes do commit.
RUN mvn -B -q package -DskipTests

# 3) Imagem final: só o Java e o pacote pronto
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=api /api/target/quarkus-app/ ./
ENV QUARKUS_HTTP_HOST=0.0.0.0 \
    QUARKUS_HTTP_PORT=7860 \
    APP_COOKIE_SECURE=true \
    QUARKUS_DATASOURCE_JDBC_MAX_SIZE=5
EXPOSE 7860
USER 1000
CMD ["java", "-Xmx384m", "-jar", "quarkus-run.jar"]
