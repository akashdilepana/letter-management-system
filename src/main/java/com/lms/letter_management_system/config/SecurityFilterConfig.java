
package com.lms.letter_management_system.config;

import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.Ordered;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
public class SecurityFilterConfig {

    @Bean
    public FilterRegistrationBean<SecurityFilter> securityFilterRegistration(
            JdbcTemplate jdbcTemplate,
            @Value("${app.public-origin:}") String publicOrigin
    ) {

        FilterRegistrationBean<SecurityFilter> registration =
                new FilterRegistrationBean<>();

        registration.setFilter(
                new SecurityFilter(jdbcTemplate, publicOrigin)
        );

        registration.addUrlPatterns("/*");
        registration.setName("securityFilter");
        registration.setOrder(Ordered.HIGHEST_PRECEDENCE);

        return registration;
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder(12);
    }
}
