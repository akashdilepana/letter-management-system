
package com.lms.letter_management_system.config;

import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.Ordered;
import org.springframework.jdbc.core.JdbcTemplate;

@Configuration
public class SecurityFilterConfig {

    @Bean
    public FilterRegistrationBean<SecurityFilter> securityFilterRegistration(
            JdbcTemplate jdbcTemplate
    ) {

        FilterRegistrationBean<SecurityFilter> registration =
                new FilterRegistrationBean<>();

        registration.setFilter(
                new SecurityFilter(jdbcTemplate)
        );

        registration.addUrlPatterns("/*");
        registration.setName("securityFilter");
        registration.setOrder(Ordered.HIGHEST_PRECEDENCE);

        return registration;
    }
}
