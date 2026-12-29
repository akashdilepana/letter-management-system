package com.lms.letter_management_system.controllers;

import org.springframework.dao.DataAccessException;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HealthController {

    private final JdbcTemplate jdbc;

    public HealthController(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    @GetMapping("/healthz")
    public ResponseEntity<Void> health() {
        try {
            boolean ready = Boolean.TRUE.equals(jdbc.queryForObject("""
                    SELECT EXISTS (
                        SELECT 1 FROM users u JOIN user_type t ON t.id = u.user_type
                        WHERE u.status = 'active' AND t.status = 'active' AND u.password_hash IS NOT NULL
                    )
                    """, Boolean.class));
            return ready ? ResponseEntity.ok().build() : ResponseEntity.status(503).build();
        } catch (DataAccessException ex) {
            return ResponseEntity.status(503).build();
        }
    }
}
