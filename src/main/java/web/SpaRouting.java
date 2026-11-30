package web;

import io.vertx.ext.web.Router;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.enterprise.event.Observes;

/**
 * Só usado na versão online, onde o front Angular é servido pelo próprio Quarkus.
 * As rotas do Angular (/contas, /transacoes...) não existem no servidor: quando a página
 * é aberta direto pelo endereço ou com F5, devolvemos o index.html e o Angular cuida da rota.
 */
@ApplicationScoped
public class SpaRouting {

    void registrar(@Observes Router router) {
        router.get("/*").handler(requisicao -> {
            String caminho = requisicao.normalizedPath();
            boolean rotaDoAngular = !caminho.equals("/")
                    && !caminho.startsWith("/api")   // endpoints REST
                    && !caminho.startsWith("/q/")    // ferramentas do Quarkus
                    && !caminho.contains(".");       // arquivos: main.js, styles.css, favicon.ico...
            if (rotaDoAngular) {
                requisicao.reroute("/");             // serve o index.html
            } else {
                requisicao.next();
            }
        });
    }
}
