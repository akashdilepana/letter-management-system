package com.lms.letter_management_system.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.datasource.init.ResourceDatabasePopulator;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.support.TransactionTemplate;

import com.lms.letter_management_system.service.LoginService;

@Configuration
public class InitialAdministratorConfig {

    @Bean
    @ConditionalOnProperty("app.bootstrap-admin-password")
    ApplicationRunner initializeAdministrator(@Value("${app.bootstrap-admin-password}") String password,
            @Value("${app.initialize-demo-database:false}") boolean initializeDemo,
            JdbcTemplate jdbc, LoginService loginService, PlatformTransactionManager transactions) {
        return args -> {
            if (initializeDemo) {
                new TransactionTemplate(transactions).executeWithoutResult(status -> initializeDemoDatabase(jdbc));
            }
            int updated = jdbc.update("""
                    UPDATE users u SET password_hash = ?
                    FROM user_type t
                    WHERE t.id = u.user_type AND u.username = 'local_admin'
                          AND u.password_hash IS NULL AND u.status = 'active'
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

    private void initializeDemoDatabase(JdbcTemplate jdbc) {
        // Serialize concurrent starts before checking and initializing the schema.
        jdbc.execute("SELECT pg_advisory_xact_lock(6534502691805712701)");
        boolean hasSetupMarker = Boolean.TRUE.equals(jdbc.queryForObject("""
                SELECT EXISTS (
                    SELECT 1 FROM information_schema.tables
                    WHERE table_schema = current_schema() AND table_name = 'lms_demo_setup'
                )
                """, Boolean.class));
        if (!hasSetupMarker) {
            int tableCount = jdbc.queryForObject("""
                    SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = current_schema()
                    """, Integer.class);
            if (tableCount != 0) {
                throw new IllegalStateException("Demo initialization requires an empty database.");
            }
            jdbc.execute("CREATE TABLE IF NOT EXISTS lms_demo_setup (id INT PRIMARY KEY)");
        }

        boolean complete = Boolean.TRUE.equals(jdbc.queryForObject(
                "SELECT EXISTS (SELECT 1 FROM lms_demo_setup WHERE id = 1)", Boolean.class));
        if (!complete) {
            new ResourceDatabasePopulator(new ClassPathResource("database/local-setup.sql"),
                    new ClassPathResource("database/letters.sql")).execute(jdbc.getDataSource());
            jdbc.update("INSERT INTO lms_demo_setup (id) VALUES (1) ON CONFLICT (id) DO NOTHING");
        }
    }
}
