package be.pwarnon.worldcup.config;

import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.info.License;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI worldcupOpenAPI() {
        return new OpenAPI().info(new Info()
                .title("World Cup 2026 API")
                .description("Groupes, classements, matches, tableau final et simulations de la Coupe du Monde FIFA 2026.")
                .version("1.0.0")
                .license(new License().name("Proprietary")));
    }
}
