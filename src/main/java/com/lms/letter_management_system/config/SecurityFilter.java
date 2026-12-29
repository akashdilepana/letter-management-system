package com.lms.letter_management_system.config;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.Set;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.filter.OncePerRequestFilter;

public class SecurityFilter extends OncePerRequestFilter {

    private static final Set<String> PUBLIC_PAGES = Set.of("/", "/login", "/error", "/favicon.ico", "/healthz");
    private static final List<String> STATIC_PREFIXES = List.of("/files/", "/css/", "/js/", "/images/", "/fonts/", "/webjars/");
    private static final Set<String> SESSION_PAGES = Set.of("/index", "/rda/index", "/pages", "/logout");
    private static final Set<String> ACCOUNT_CHANGES = Set.of(
            "/admin/save-user", "/admin/update-user", "/admin/deactivate-user", "/admin/reactivate-user",
            "/admin/user-type-save", "/admin/user-type-update", "/admin/deactivate-user-Type",
            "/admin/reactivate-user-Type", "/allusers/save");
    private static final Map<String, String> ADMIN_READS = Map.of(
            "/admin/users", "/users", "/admin/search-user-types", "/users", "/admin/search-user-designation", "/users",
            "/admin/userType", "/userType", "/admin/getpages", "/userType", "/admin/get-userType", "/userType");

    private final JdbcTemplate jdbcTemplate;
    private final String publicOrigin;

    public SecurityFilter(JdbcTemplate jdbcTemplate, String publicOrigin) {
        this.jdbcTemplate = jdbcTemplate;
        this.publicOrigin = publicOrigin;
    }

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws ServletException, IOException {
        String path = request.getServletPath();
        if (!isRead(request) && !expectedOrigin(request).equals(request.getHeader("Origin"))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        if (PUBLIC_PAGES.contains(path) || STATIC_PREFIXES.stream().anyMatch(path::startsWith)) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = request.getSession(false);
        Object userId = session == null ? null : session.getAttribute("uid");
        Object passwordHash = session == null ? null : session.getAttribute("passwordHash");
        if (!(userId instanceof Number) || !(passwordHash instanceof String) || !hasActiveSession(userId, passwordHash)) {
            if (session != null) {
                session.invalidate();
            }
            if (isApiPath(path)) {
                response.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            } else {
                response.sendRedirect(request.getContextPath() + "/login");
            }
            return;
        }

        boolean allowed = SESSION_PAGES.contains(path) || (
                ACCOUNT_CHANGES.contains(path)
                        ? canAccess(userId, "/users") && canAccess(userId, "/userType")
                        : canAccess(userId, permissionPage(path)));
        if (!allowed) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        response.setHeader("Cache-Control", "no-store");
        chain.doFilter(request, response);
    }

    private boolean isRead(HttpServletRequest request) {
        return "GET".equals(request.getMethod()) || "HEAD".equals(request.getMethod());
    }

    private String expectedOrigin(HttpServletRequest request) {
        if (!publicOrigin.isBlank()) {
            return publicOrigin;
        }
        String scheme = request.getScheme();
        int port = request.getServerPort();
        boolean defaultPort = "https".equals(scheme) ? port == 443 : port == 80;
        return scheme + "://" + request.getServerName() + (defaultPort ? "" : ":" + port);
    }

    private boolean hasActiveSession(Object userId, Object passwordHash) {
        return Boolean.TRUE.equals(jdbcTemplate.queryForObject("""
                SELECT EXISTS (
                    SELECT 1 FROM users u JOIN user_type ut ON ut.id = u.user_type
                    WHERE u.id = ? AND u.status = 'active' AND ut.status = 'active'
                          AND BINARY u.password_hash = BINARY ?
                )
                """, Boolean.class, userId, passwordHash));
    }

    private boolean canAccess(Object userId, String page) {
        return Boolean.TRUE.equals(jdbcTemplate.queryForObject("""
                SELECT EXISTS (
                    SELECT 1 FROM pages p JOIN users u ON u.id = ? JOIN user_type ut ON ut.id = u.user_type
                    WHERE (p.url = ? OR p.url = SUBSTRING(?, 2)) AND p.status = 'active'
                          AND u.status = 'active' AND ut.status = 'active'
                          AND JSON_CONTAINS(ut.pages, CAST(p.id AS JSON))
                )
                """, Boolean.class, userId, page, page));
    }

    private String permissionPage(String path) {
        if (path.startsWith("/dashboard/")) {
            return "/index";
        }
        if (path.startsWith("/letter/")) {
            return "/letters";
        }
        if (path.equals("/allusers") || path.startsWith("/allusers/") || path.startsWith("/admin/user/")) {
            return "/users";
        }
        if (path.startsWith("/admin/topLvlDes/") || path.equals("/admin/toplvldesignation")
                || path.matches("/admin/(save|update|deactivate|reactivate)-toplvldesignation")) {
            return "/topLevelDesignation";
        }
        if (path.startsWith("/admin/divisionLvlDes/") || path.equals("/admin/divisionlvldesignation")
                || path.matches("/admin/(save|update|deactivate|reactivate)-divisionlvldesignation")) {
            return "/divisionLevelDesignation";
        }
        return ADMIN_READS.getOrDefault(path, path);
    }

    private boolean isApiPath(String path) {
        return path.equals("/pages") || path.startsWith("/letter/") || path.startsWith("/dashboard/")
                || path.startsWith("/admin/") || path.equals("/allusers") || path.startsWith("/allusers/");
    }
}
