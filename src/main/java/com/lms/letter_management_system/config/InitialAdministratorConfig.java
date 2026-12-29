package com.lms.letter_management_system.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.jdbc.core.JdbcTemplate;

import com.lms.letter_management_system.service.LoginService;

@Configuration
public class InitialAdministratorConfig {

    @Bean
    @ConditionalOnProperty("app.bootstrap-admin-password")
    ApplicationRunner initializeAdministrator(@Value("${app.bootstrap-admin-password}") String password,
            JdbcTemplate jdbc, LoginService loginService) {
        return args -> {
            int updated = jdbc.update("""
                    UPDATE users u JOIN user_type t ON t.id = u.user_type
                    SET u.password_hash = ?
                    WHERE u.username = 'local_admin' AND u.password_hash IS NULL AND u.status = 'active'
                          AND t.name = 'Local Administrator' AND t.status = 'active'
                    """, loginService.hashPassword(password));
            if (updated == 0 && Boolean.TRUE.equals(jdbc.queryForObject("""
                    SELECT NOT EXISTS (
                        SELECT 1 FROM users u JOIN user_type t ON t.id = u.user_type
                        WHERE u.username = 'local_admin' AND u.password_hash IS NOT NULL AND u.status = 'active'
                              AND t.name = 'Local Administrator' AND t.status = 'active'
                    )
                    """, Boolean.class))) {
                throw new IllegalStateException("Initialize the local_admin account before setting its password.");
            }
        };
    }
}
